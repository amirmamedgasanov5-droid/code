.class public final LQ/p;
.super LQ/W;
.source "SourceFile"


# instance fields
.field public W:LR/r0;

.field public X:Lv0/Y;

.field public Y:LQ/q;

.field public Z:J


# virtual methods
.method public final e1()V
    .locals 2

    sget-wide v0, Landroidx/compose/animation/a;->a:J

    iput-wide v0, p0, LQ/p;->Z:J

    return-void
.end method

.method public final m(Le1/N;Le1/K;J)Le1/M;
    .locals 7

    invoke-interface {p2, p3, p4}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    invoke-interface {p1}, Le1/q;->c0()Z

    move-result p3

    const-wide v0, 0xffffffffL

    const/16 p4, 0x20

    if-eqz p3, :cond_0

    iget p3, p2, Le1/X;->I:I

    iget v2, p2, Le1/X;->J:I

    int-to-long v3, p3

    shl-long/2addr v3, p4

    int-to-long v5, v2

    and-long/2addr v5, v0

    or-long v2, v3, v5

    goto :goto_0

    :cond_0
    iget-object p3, p0, LQ/p;->W:LR/r0;

    if-nez p3, :cond_1

    iget p3, p2, Le1/X;->I:I

    iget v2, p2, Le1/X;->J:I

    int-to-long v3, p3

    shl-long/2addr v3, p4

    int-to-long v5, v2

    and-long/2addr v5, v0

    or-long v2, v3, v5

    iput-wide v2, p0, LQ/p;->Z:J

    goto :goto_0

    :cond_1
    iget v2, p2, Le1/X;->I:I

    iget v3, p2, Le1/X;->J:I

    int-to-long v4, v2

    shl-long/2addr v4, p4

    int-to-long v2, v3

    and-long/2addr v2, v0

    or-long/2addr v2, v4

    new-instance v4, LQ/o;

    const/4 v5, 0x0

    invoke-direct {v4, p0, v2, v3, v5}, LQ/o;-><init>(LQ/p;JI)V

    new-instance v5, LQ/o;

    const/4 v6, 0x1

    invoke-direct {v5, p0, v2, v3, v6}, LQ/o;-><init>(LQ/p;JI)V

    invoke-virtual {p3, v4, v5}, LR/r0;->a(LK4/c;LK4/c;)LR/q0;

    move-result-object p3

    iget-object v2, p0, LQ/p;->Y:LQ/q;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, LR/q0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LD1/l;

    iget-wide v2, v2, LD1/l;->a:J

    invoke-virtual {p3}, LR/q0;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, LD1/l;

    iget-wide v4, p3, LD1/l;->a:J

    iput-wide v4, p0, LQ/p;->Z:J

    :goto_0
    shr-long p3, v2, p4

    long-to-int p3, p3

    and-long/2addr v0, v2

    long-to-int p4, v0

    new-instance v0, LQ/n;

    invoke-direct {v0, p0, p2, v2, v3}, LQ/n;-><init>(LQ/p;Le1/X;J)V

    sget-object p2, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, p3, p4, p2, v0}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method
