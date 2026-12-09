.class public final Ls4/d;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/p;
.implements Lg1/q;


# instance fields
.field public W:Ls4/b;


# virtual methods
.method public final C0(Lg1/j0;)V
    .locals 1

    invoke-virtual {p1}, Lg1/j0;->t1()LH0/p;

    move-result-object v0

    iget-boolean v0, v0, LH0/p;->V:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Ls4/d;->W:Ls4/b;

    iget-object v0, v0, Ls4/b;->c:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final Z0()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final d1()V
    .locals 2

    iget-object v0, p0, Ls4/d;->W:Ls4/b;

    iget-object v0, v0, Ls4/b;->c:Lv0/g0;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final m0(Lg1/K;)V
    .locals 9

    invoke-virtual {p1}, Lg1/K;->c()V

    iget-object v0, p0, Ls4/d;->W:Ls4/b;

    iget-object v3, v0, Ls4/b;->a:LR0/c;

    new-instance v6, LZ2/d;

    const/16 v0, 0x8

    invoke-direct {v6, p0, v0, p1}, LZ2/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v0, p1, Lg1/K;->I:LQ0/b;

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v0

    const/16 v2, 0x20

    shr-long v4, v0, v2

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    float-to-int v4, v4

    const-wide v7, 0xffffffffL

    and-long/2addr v0, v7

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    float-to-int v0, v0

    int-to-long v4, v4

    shl-long v1, v4, v2

    int-to-long v4, v0

    and-long/2addr v4, v7

    or-long/2addr v4, v1

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v6}, LP3/u0;->a(Lg1/m;LQ0/d;LR0/c;JLK4/c;)V

    return-void
.end method
