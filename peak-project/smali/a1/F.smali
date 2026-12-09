.class public final La1/F;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LD1/c;
.implements LB4/d;


# instance fields
.field public final synthetic I:La1/H;

.field public final J:LU4/g;

.field public K:LU4/g;

.field public L:La1/k;

.field public final M:LB4/j;

.field public final synthetic N:La1/H;


# direct methods
.method public constructor <init>(La1/H;LU4/g;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La1/F;->N:La1/H;

    iput-object p1, p0, La1/F;->I:La1/H;

    iput-object p2, p0, La1/F;->J:LU4/g;

    sget-object p1, La1/k;->J:La1/k;

    iput-object p1, p0, La1/F;->L:La1/k;

    sget-object p1, LB4/j;->I:LB4/j;

    iput-object p1, p0, La1/F;->M:LB4/j;

    return-void
.end method


# virtual methods
.method public final A(F)I
    .locals 1

    iget-object v0, p0, La1/F;->I:La1/H;

    invoke-interface {v0, p1}, LD1/c;->A(F)I

    move-result p1

    return p1
.end method

.method public final D0(F)J
    .locals 2

    iget-object v0, p0, La1/F;->I:La1/H;

    invoke-interface {v0, p1}, LD1/c;->D0(F)J

    move-result-wide v0

    return-wide v0
.end method

.method public final L()F
    .locals 1

    iget-object v0, p0, La1/F;->I:La1/H;

    invoke-virtual {v0}, La1/H;->L()F

    move-result v0

    return v0
.end method

.method public final L0(I)F
    .locals 1

    iget-object v0, p0, La1/F;->I:La1/H;

    invoke-interface {v0, p1}, LD1/c;->L0(I)F

    move-result p1

    return p1
.end method

.method public final M()Lh1/O0;
    .locals 1

    iget-object v0, p0, La1/F;->N:La1/H;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    iget-object v0, v0, Lg1/I;->h0:Lh1/O0;

    return-object v0
.end method

.method public final N(JLK4/e;LD4/c;)Ljava/lang/Object;
    .locals 6

    instance-of v0, p4, La1/C;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, La1/C;

    iget v1, v0, La1/C;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, La1/C;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, La1/C;

    invoke-direct {v0, p0, p4}, La1/C;-><init>(La1/F;LD4/c;)V

    :goto_0
    iget-object p4, v0, La1/C;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, La1/C;->O:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, La1/C;->L:LU4/o0;

    :try_start_0
    invoke-static {p4}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p2

    goto :goto_2

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p4}, LP3/g5;->b(Ljava/lang/Object;)V

    const-wide/16 v4, 0x0

    cmp-long p4, p1, v4

    if-gtz p4, :cond_3

    iget-object p4, p0, La1/F;->K:LU4/g;

    if-eqz p4, :cond_3

    new-instance v2, La1/l;

    invoke-direct {v2, p1, p2}, La1/l;-><init>(J)V

    invoke-static {v2}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v2

    invoke-virtual {p4, v2}, LU4/g;->y(Ljava/lang/Object;)V

    :cond_3
    iget-object p4, p0, La1/F;->N:La1/H;

    invoke-virtual {p4}, LH0/p;->Y0()LU4/w;

    move-result-object p4

    new-instance v2, La1/D;

    const/4 v4, 0x0

    invoke-direct {v2, p1, p2, p0, v4}, La1/D;-><init>(JLa1/F;LB4/d;)V

    const/4 p1, 0x3

    invoke-static {p4, v4, v4, v2, p1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object p1

    :try_start_1
    iput-object p1, v0, La1/C;->L:LU4/o0;

    iput v3, v0, La1/C;->O:I

    invoke-interface {p3, p0, v0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne p4, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    sget-object p2, La1/b;->J:La1/b;

    invoke-interface {p1, p2}, LU4/Y;->c(Ljava/util/concurrent/CancellationException;)V

    return-object p4

    :goto_2
    sget-object p3, La1/b;->J:La1/b;

    invoke-interface {p1, p3}, LU4/Y;->c(Ljava/util/concurrent/CancellationException;)V

    throw p2
.end method

.method public final O(JLK4/e;LD4/a;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p4, La1/E;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, La1/E;

    iget v1, v0, La1/E;->N:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, La1/E;->N:I

    goto :goto_0

    :cond_0
    new-instance v0, La1/E;

    invoke-direct {v0, p0, p4}, La1/E;-><init>(La1/F;LD4/a;)V

    :goto_0
    iget-object p4, v0, La1/E;->L:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, La1/E;->N:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    :try_start_0
    invoke-static {p4}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch La1/l; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p4}, LP3/g5;->b(Ljava/lang/Object;)V

    :try_start_1
    iput v3, v0, La1/E;->N:I

    invoke-virtual {p0, p1, p2, p3, v0}, La1/F;->N(JLK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p4
    :try_end_1
    .catch La1/l; {:try_start_1 .. :try_end_1} :catch_0

    if-ne p4, v1, :cond_3

    return-object v1

    :catch_0
    const/4 p4, 0x0

    :cond_3
    :goto_1
    return-object p4
.end method

.method public final S0(J)F
    .locals 1

    iget-object v0, p0, La1/F;->I:La1/H;

    invoke-interface {v0, p1, p2}, LD1/c;->S0(J)F

    move-result p1

    return p1
.end method

.method public final U0(F)F
    .locals 1

    iget-object v0, p0, La1/F;->I:La1/H;

    invoke-virtual {v0}, La1/H;->j()F

    move-result v0

    div-float/2addr p1, v0

    return p1
.end method

.method public final c(La1/k;LB4/d;)Ljava/lang/Object;
    .locals 2

    new-instance v0, LU4/g;

    invoke-static {p2}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object p2

    const/4 v1, 0x1

    invoke-direct {v0, v1, p2}, LU4/g;-><init>(ILB4/d;)V

    invoke-virtual {v0}, LU4/g;->p()V

    iput-object p1, p0, La1/F;->L:La1/k;

    iput-object v0, p0, La1/F;->K:LU4/g;

    invoke-virtual {v0}, LU4/g;->o()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final f0(J)J
    .locals 1

    iget-object v0, p0, La1/F;->I:La1/H;

    invoke-interface {v0, p1, p2}, LD1/c;->f0(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public final i0(F)J
    .locals 2

    iget-object v0, p0, La1/F;->I:La1/H;

    invoke-interface {v0, p1}, LD1/c;->i0(F)J

    move-result-wide v0

    return-wide v0
.end method

.method public final j()F
    .locals 1

    iget-object v0, p0, La1/F;->I:La1/H;

    invoke-virtual {v0}, La1/H;->j()F

    move-result v0

    return v0
.end method

.method public final l0(J)J
    .locals 1

    iget-object v0, p0, La1/F;->I:La1/H;

    invoke-interface {v0, p1, p2}, LD1/c;->l0(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public final m()J
    .locals 10

    iget-object v0, p0, La1/F;->N:La1/H;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v1

    iget-object v1, v1, Lg1/I;->h0:Lh1/O0;

    invoke-interface {v1}, Lh1/O0;->g()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, LD1/c;->f0(J)J

    move-result-wide v1

    iget-wide v3, v0, La1/H;->g0:J

    const/16 v0, 0x20

    shr-long v5, v1, v0

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    shr-long v6, v3, v0

    long-to-int v6, v6

    int-to-float v6, v6

    sub-float/2addr v5, v6

    const/4 v6, 0x0

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v5, v7

    const-wide v8, 0xffffffffL

    and-long/2addr v1, v8

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    and-long v2, v3, v8

    long-to-int v2, v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-static {v6, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v1, v7

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v4, v1

    shl-long v0, v2, v0

    and-long v2, v4, v8

    or-long/2addr v0, v2

    return-wide v0
.end method

.method public final o0(F)F
    .locals 1

    iget-object v0, p0, La1/F;->I:La1/H;

    invoke-virtual {v0}, La1/H;->j()F

    move-result v0

    mul-float/2addr v0, p1

    return v0
.end method

.method public final q()LB4/i;
    .locals 1

    iget-object v0, p0, La1/F;->M:LB4/j;

    return-object v0
.end method

.method public final q0(J)F
    .locals 1

    iget-object v0, p0, La1/F;->I:La1/H;

    invoke-interface {v0, p1, p2}, LD1/c;->q0(J)F

    move-result p1

    return p1
.end method

.method public final y(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, La1/F;->N:La1/H;

    iget-object v1, v0, La1/H;->d0:Lx0/b;

    monitor-enter v1

    :try_start_0
    iget-object v0, v0, La1/H;->c0:Lx0/b;

    invoke-virtual {v0, p0}, Lx0/b;->k(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    iget-object v0, p0, La1/F;->J:LU4/g;

    invoke-virtual {v0, p1}, LU4/g;->y(Ljava/lang/Object;)V

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1

    throw p1
.end method
