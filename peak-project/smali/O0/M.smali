.class public final LO0/M;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LO0/B;


# instance fields
.field public I:I

.field public J:F

.field public K:F

.field public L:F

.field public M:F

.field public N:F

.field public O:F

.field public P:J

.field public Q:J

.field public R:F

.field public S:F

.field public T:F

.field public U:F

.field public V:J

.field public W:LO0/P;

.field public X:Z

.field public Y:I

.field public Z:J

.field public a0:LD1/c;

.field public b0:LD1/m;

.field public c0:LG0/a;

.field public d0:LO0/n;

.field public e0:I

.field public f0:LO0/q;


# virtual methods
.method public final D(J)V
    .locals 2

    iget-wide v0, p0, LO0/M;->V:J

    invoke-static {v0, v1, p1, p2}, LO0/T;->a(JJ)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, LO0/M;->I:I

    or-int/lit16 v0, v0, 0x1000

    iput v0, p0, LO0/M;->I:I

    iput-wide p1, p0, LO0/M;->V:J

    :cond_0
    return-void
.end method

.method public final L()F
    .locals 1

    iget-object v0, p0, LO0/M;->a0:LD1/c;

    invoke-interface {v0}, LD1/c;->L()F

    move-result v0

    return v0
.end method

.method public final R0(LO0/P;)V
    .locals 1

    iget-object v0, p0, LO0/M;->W:LO0/P;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, LO0/M;->I:I

    or-int/lit16 v0, v0, 0x2000

    iput v0, p0, LO0/M;->I:I

    iput-object p1, p0, LO0/M;->W:LO0/P;

    :cond_0
    return-void
.end method

.method public final a()J
    .locals 2

    iget-wide v0, p0, LO0/M;->Z:J

    return-wide v0
.end method

.method public final b(F)V
    .locals 1

    iget v0, p0, LO0/M;->S:F

    cmpg-float v0, v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, LO0/M;->I:I

    or-int/lit16 v0, v0, 0x200

    iput v0, p0, LO0/M;->I:I

    iput p1, p0, LO0/M;->S:F

    :goto_0
    return-void
.end method

.method public final d(F)V
    .locals 1

    iget v0, p0, LO0/M;->M:F

    cmpg-float v0, v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, LO0/M;->I:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, LO0/M;->I:I

    iput p1, p0, LO0/M;->M:F

    :goto_0
    return-void
.end method

.method public final e(J)V
    .locals 2

    iget-wide v0, p0, LO0/M;->Q:J

    invoke-static {v0, v1, p1, p2}, LO0/u;->c(JJ)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, LO0/M;->I:I

    or-int/lit16 v0, v0, 0x80

    iput v0, p0, LO0/M;->I:I

    iput-wide p1, p0, LO0/M;->Q:J

    :cond_0
    return-void
.end method

.method public final f(F)V
    .locals 1

    iget v0, p0, LO0/M;->L:F

    cmpg-float v0, v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, LO0/M;->I:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, LO0/M;->I:I

    iput p1, p0, LO0/M;->L:F

    :goto_0
    return-void
.end method

.method public final g()F
    .locals 1

    iget v0, p0, LO0/M;->J:F

    return v0
.end method

.method public final h(F)V
    .locals 1

    iget v0, p0, LO0/M;->K:F

    cmpg-float v0, v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, LO0/M;->I:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, LO0/M;->I:I

    iput p1, p0, LO0/M;->K:F

    :goto_0
    return-void
.end method

.method public final h0(I)V
    .locals 2

    iget v0, p0, LO0/M;->Y:I

    invoke-static {v0, p1}, LO0/q;->q(II)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, LO0/M;->I:I

    const v1, 0x8000

    or-int/2addr v0, v1

    iput v0, p0, LO0/M;->I:I

    iput p1, p0, LO0/M;->Y:I

    :cond_0
    return-void
.end method

.method public final i(F)V
    .locals 1

    iget v0, p0, LO0/M;->O:F

    cmpg-float v0, v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, LO0/M;->I:I

    or-int/lit8 v0, v0, 0x20

    iput v0, p0, LO0/M;->I:I

    iput p1, p0, LO0/M;->O:F

    :goto_0
    return-void
.end method

.method public final j()F
    .locals 1

    iget-object v0, p0, LO0/M;->a0:LD1/c;

    invoke-interface {v0}, LD1/c;->j()F

    move-result v0

    return v0
.end method

.method public final k(LO0/n;)V
    .locals 2

    iget-object v0, p0, LO0/M;->d0:LO0/n;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, LO0/M;->I:I

    const/high16 v1, 0x40000

    or-int/2addr v0, v1

    iput v0, p0, LO0/M;->I:I

    iput-object p1, p0, LO0/M;->d0:LO0/n;

    :cond_0
    return-void
.end method

.method public final l(F)V
    .locals 1

    iget v0, p0, LO0/M;->T:F

    cmpg-float v0, v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, LO0/M;->I:I

    or-int/lit16 v0, v0, 0x400

    iput v0, p0, LO0/M;->I:I

    iput p1, p0, LO0/M;->T:F

    :goto_0
    return-void
.end method

.method public final n(F)V
    .locals 1

    iget v0, p0, LO0/M;->N:F

    cmpg-float v0, v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, LO0/M;->I:I

    or-int/lit8 v0, v0, 0x10

    iput v0, p0, LO0/M;->I:I

    iput p1, p0, LO0/M;->N:F

    :goto_0
    return-void
.end method

.method public final o(J)V
    .locals 2

    iget-wide v0, p0, LO0/M;->P:J

    invoke-static {v0, v1, p1, p2}, LO0/u;->c(JJ)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, LO0/M;->I:I

    or-int/lit8 v0, v0, 0x40

    iput v0, p0, LO0/M;->I:I

    iput-wide p1, p0, LO0/M;->P:J

    :cond_0
    return-void
.end method

.method public final p(F)V
    .locals 1

    iget v0, p0, LO0/M;->U:F

    cmpg-float v0, v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, LO0/M;->I:I

    or-int/lit16 v0, v0, 0x800

    iput v0, p0, LO0/M;->I:I

    iput p1, p0, LO0/M;->U:F

    :goto_0
    return-void
.end method

.method public final r()F
    .locals 1

    iget v0, p0, LO0/M;->K:F

    return v0
.end method

.method public final s(F)V
    .locals 1

    iget v0, p0, LO0/M;->J:F

    cmpg-float v0, v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, LO0/M;->I:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, LO0/M;->I:I

    iput p1, p0, LO0/M;->J:F

    :goto_0
    return-void
.end method

.method public final t(F)V
    .locals 1

    iget v0, p0, LO0/M;->R:F

    cmpg-float v0, v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, LO0/M;->I:I

    or-int/lit16 v0, v0, 0x100

    iput v0, p0, LO0/M;->I:I

    iput p1, p0, LO0/M;->R:F

    :goto_0
    return-void
.end method

.method public final u(I)V
    .locals 2

    iget v0, p0, LO0/M;->e0:I

    invoke-static {v0, p1}, LO0/q;->p(II)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, LO0/M;->I:I

    const/high16 v1, 0x80000

    or-int/2addr v0, v1

    iput v0, p0, LO0/M;->I:I

    iput p1, p0, LO0/M;->e0:I

    :cond_0
    return-void
.end method

.method public final v(LG0/a;)V
    .locals 2

    iget-object v0, p0, LO0/M;->c0:LG0/a;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, LO0/M;->I:I

    const/high16 v1, 0x20000

    or-int/2addr v0, v1

    iput v0, p0, LO0/M;->I:I

    iput-object p1, p0, LO0/M;->c0:LG0/a;

    :cond_0
    return-void
.end method

.method public final w(Z)V
    .locals 1

    iget-boolean v0, p0, LO0/M;->X:Z

    if-eq v0, p1, :cond_0

    iget v0, p0, LO0/M;->I:I

    or-int/lit16 v0, v0, 0x4000

    iput v0, p0, LO0/M;->I:I

    iput-boolean p1, p0, LO0/M;->X:Z

    :cond_0
    return-void
.end method
