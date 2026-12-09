.class public final Lg1/a0;
.super Le1/X;
.source "SourceFile"

# interfaces
.implements Le1/K;
.implements Lg1/a;
.implements Lg1/c0;


# instance fields
.field public final N:Lg1/M;

.field public O:Z

.field public P:I

.field public Q:I

.field public R:Z

.field public S:Z

.field public T:Lg1/G;

.field public U:Z

.field public V:J

.field public W:LK4/c;

.field public X:LR0/c;

.field public Y:F

.field public Z:Z

.field public a0:Ljava/lang/Object;

.field public b0:Z

.field public c0:Z

.field public d0:Z

.field public e0:Z

.field public f0:Z

.field public final g0:Lg1/J;

.field public final h0:Lx0/b;

.field public i0:Z

.field public j0:Z

.field public k0:J

.field public final l0:Lg1/Z;

.field public final m0:Lg1/Z;

.field public n0:F

.field public o0:Z

.field public p0:LK4/c;

.field public q0:LR0/c;

.field public r0:J

.field public s0:F

.field public final t0:Lg1/Z;

.field public u0:Z


# direct methods
.method public constructor <init>(Lg1/M;)V
    .locals 4

    invoke-direct {p0}, Le1/X;-><init>()V

    iput-object p1, p0, Lg1/a0;->N:Lg1/M;

    const p1, 0x7fffffff

    iput p1, p0, Lg1/a0;->P:I

    iput p1, p0, Lg1/a0;->Q:I

    sget-object p1, Lg1/G;->K:Lg1/G;

    iput-object p1, p0, Lg1/a0;->T:Lg1/G;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lg1/a0;->V:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lg1/a0;->Z:Z

    new-instance v2, Lg1/J;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lg1/J;-><init>(Lg1/a;I)V

    iput-object v2, p0, Lg1/a0;->g0:Lg1/J;

    new-instance v2, Lx0/b;

    const/16 v3, 0x10

    new-array v3, v3, [Lg1/a0;

    invoke-direct {v2, v3}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object v2, p0, Lg1/a0;->h0:Lx0/b;

    iput-boolean p1, p0, Lg1/a0;->i0:Z

    const/16 p1, 0xf

    const/4 v2, 0x0

    invoke-static {v2, v2, p1}, LD1/b;->b(III)J

    move-result-wide v2

    iput-wide v2, p0, Lg1/a0;->k0:J

    new-instance p1, Lg1/Z;

    const/4 v2, 0x1

    invoke-direct {p1, p0, v2}, Lg1/Z;-><init>(Lg1/a0;I)V

    iput-object p1, p0, Lg1/a0;->l0:Lg1/Z;

    new-instance p1, Lg1/Z;

    const/4 v2, 0x0

    invoke-direct {p1, p0, v2}, Lg1/Z;-><init>(Lg1/a0;I)V

    iput-object p1, p0, Lg1/a0;->m0:Lg1/Z;

    iput-wide v0, p0, Lg1/a0;->r0:J

    new-instance p1, Lg1/Z;

    const/4 v0, 0x2

    invoke-direct {p1, p0, v0}, Lg1/Z;-><init>(Lg1/a0;I)V

    iput-object p1, p0, Lg1/a0;->t0:Lg1/Z;

    return-void
.end method


# virtual methods
.method public final A0(Le1/l;)I
    .locals 6

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    iget-object v1, v0, Lg1/M;->a:Lg1/I;

    invoke-virtual {v1}, Lg1/I;->u()Lg1/I;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, v1, Lg1/I;->n0:Lg1/M;

    iget-object v1, v1, Lg1/M;->d:Lg1/E;

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    sget-object v3, Lg1/E;->I:Lg1/E;

    iget-object v4, p0, Lg1/a0;->g0:Lg1/J;

    const/4 v5, 0x1

    if-ne v1, v3, :cond_1

    iput-boolean v5, v4, Lg1/J;->c:Z

    goto :goto_1

    :cond_1
    iget-object v1, v0, Lg1/M;->a:Lg1/I;

    invoke-virtual {v1}, Lg1/I;->u()Lg1/I;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, v1, Lg1/I;->n0:Lg1/M;

    iget-object v2, v1, Lg1/M;->d:Lg1/E;

    :cond_2
    sget-object v1, Lg1/E;->K:Lg1/E;

    if-ne v2, v1, :cond_3

    iput-boolean v5, v4, Lg1/J;->d:Z

    :cond_3
    :goto_1
    iput-boolean v5, p0, Lg1/a0;->U:Z

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v0

    invoke-virtual {v0, p1}, Lg1/Q;->A0(Le1/l;)I

    move-result p1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lg1/a0;->U:Z

    return p1
.end method

.method public final C0()I
    .locals 1

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v0

    invoke-virtual {v0}, Le1/X;->C0()I

    move-result v0

    return v0
.end method

.method public final F0()I
    .locals 1

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v0

    invoke-virtual {v0}, Le1/X;->F0()I

    move-result v0

    return v0
.end method

.method public final G()Lg1/a;
    .locals 1

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    iget-object v0, v0, Lg1/M;->a:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, v0, Lg1/I;->n0:Lg1/M;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lg1/M;->p:Lg1/a0;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public final H()V
    .locals 10

    const/4 v0, 0x1

    iput-boolean v0, p0, Lg1/a0;->j0:Z

    iget-object v1, p0, Lg1/a0;->g0:Lg1/J;

    invoke-virtual {v1}, Lg1/J;->h()V

    iget-boolean v2, p0, Lg1/a0;->e0:Z

    const/4 v3, 0x0

    iget-object v4, p0, Lg1/a0;->N:Lg1/M;

    if-eqz v2, :cond_1

    iget-object v2, v4, Lg1/M;->a:Lg1/I;

    invoke-virtual {v2}, Lg1/I;->y()Lx0/b;

    move-result-object v2

    iget-object v5, v2, Lx0/b;->I:[Ljava/lang/Object;

    iget v2, v2, Lx0/b;->K:I

    move v6, v3

    :goto_0
    if-ge v6, v2, :cond_1

    aget-object v7, v5, v6

    check-cast v7, Lg1/I;

    invoke-virtual {v7}, Lg1/I;->q()Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-virtual {v7}, Lg1/I;->r()Lg1/G;

    move-result-object v8

    sget-object v9, Lg1/G;->I:Lg1/G;

    if-ne v8, v9, :cond_0

    invoke-static {v7}, Lg1/I;->Q(Lg1/I;)Z

    move-result v7

    if-eqz v7, :cond_0

    iget-object v7, v4, Lg1/M;->a:Lg1/I;

    const/4 v8, 0x7

    invoke-static {v7, v3, v8}, Lg1/I;->X(Lg1/I;ZI)V

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    iget-boolean v2, p0, Lg1/a0;->f0:Z

    if-nez v2, :cond_2

    iget-boolean v2, p0, Lg1/a0;->U:Z

    if-nez v2, :cond_4

    invoke-virtual {p0}, Lg1/a0;->p0()Lg1/u;

    move-result-object v2

    iget-boolean v2, v2, Lg1/Q;->S:Z

    if-nez v2, :cond_4

    iget-boolean v2, p0, Lg1/a0;->e0:Z

    if-eqz v2, :cond_4

    :cond_2
    iput-boolean v3, p0, Lg1/a0;->e0:Z

    iget-object v2, v4, Lg1/M;->d:Lg1/E;

    sget-object v5, Lg1/E;->K:Lg1/E;

    iput-object v5, v4, Lg1/M;->d:Lg1/E;

    invoke-virtual {v4, v3}, Lg1/M;->g(Z)V

    iget-object v5, v4, Lg1/M;->a:Lg1/I;

    invoke-static {v5}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v6

    check-cast v6, Lh1/v;

    invoke-virtual {v6}, Lh1/v;->getSnapshotObserver()Lg1/u0;

    move-result-object v6

    iget-object v7, v6, Lg1/u0;->e:Lg1/e;

    iget-object v8, p0, Lg1/a0;->m0:Lg1/Z;

    invoke-virtual {v6, v5, v7, v8}, Lg1/u0;->a(Lg1/t0;LK4/c;LK4/a;)V

    iput-object v2, v4, Lg1/M;->d:Lg1/E;

    invoke-virtual {p0}, Lg1/a0;->p0()Lg1/u;

    move-result-object v2

    iget-boolean v2, v2, Lg1/Q;->S:Z

    if-eqz v2, :cond_3

    iget-boolean v2, v4, Lg1/M;->j:Z

    if-eqz v2, :cond_3

    invoke-virtual {p0}, Lg1/a0;->requestLayout()V

    :cond_3
    iput-boolean v3, p0, Lg1/a0;->f0:Z

    :cond_4
    iget-boolean v2, v1, Lg1/J;->d:Z

    if-eqz v2, :cond_5

    iput-boolean v0, v1, Lg1/J;->e:Z

    :cond_5
    iget-boolean v0, v1, Lg1/J;->b:Z

    if-eqz v0, :cond_6

    invoke-virtual {v1}, Lg1/J;->e()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v1}, Lg1/J;->g()V

    :cond_6
    iput-boolean v3, p0, Lg1/a0;->j0:Z

    return-void
.end method

.method public final H0(JFLK4/c;)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-wide v1, p1

    move v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lg1/a0;->b1(JFLK4/c;LR0/c;)V

    return-void
.end method

.method public final I0(JFLR0/c;)V
    .locals 6

    const/4 v4, 0x0

    move-object v0, p0

    move-wide v1, p1

    move v3, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lg1/a0;->b1(JFLK4/c;LR0/c;)V

    return-void
.end method

.method public final M(LG1/e;)V
    .locals 4

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    iget-object v0, v0, Lg1/M;->a:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->y()Lx0/b;

    move-result-object v0

    iget-object v1, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    aget-object v3, v1, v2

    check-cast v3, Lg1/I;

    iget-object v3, v3, Lg1/I;->n0:Lg1/M;

    iget-object v3, v3, Lg1/M;->p:Lg1/a0;

    invoke-virtual {p1, v3}, LG1/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final N()Z
    .locals 1

    iget-boolean v0, p0, Lg1/a0;->b0:Z

    return v0
.end method

.method public final P0()Ljava/util/List;
    .locals 9

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    iget-object v1, v0, Lg1/M;->a:Lg1/I;

    invoke-virtual {v1}, Lg1/I;->h0()V

    iget-boolean v1, p0, Lg1/a0;->i0:Z

    iget-object v2, p0, Lg1/a0;->h0:Lx0/b;

    if-nez v1, :cond_0

    invoke-virtual {v2}, Lx0/b;->g()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, v0, Lg1/M;->a:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->y()Lx0/b;

    move-result-object v1

    iget-object v3, v1, Lx0/b;->I:[Ljava/lang/Object;

    iget v1, v1, Lx0/b;->K:I

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v1, :cond_2

    aget-object v6, v3, v5

    check-cast v6, Lg1/I;

    iget v7, v2, Lx0/b;->K:I

    if-gt v7, v5, :cond_1

    iget-object v6, v6, Lg1/I;->n0:Lg1/M;

    iget-object v6, v6, Lg1/M;->p:Lg1/a0;

    invoke-virtual {v2, v6}, Lx0/b;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    iget-object v6, v6, Lg1/I;->n0:Lg1/M;

    iget-object v6, v6, Lg1/M;->p:Lg1/a0;

    iget-object v7, v2, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v8, v7, v5

    aput-object v6, v7, v5

    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Lg1/I;->n()Ljava/util/List;

    move-result-object v0

    check-cast v0, LO/F;

    iget-object v0, v0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    iget v0, v0, Lx0/b;->K:I

    iget v1, v2, Lx0/b;->K:I

    invoke-virtual {v2, v0, v1}, Lx0/b;->m(II)V

    iput-boolean v4, p0, Lg1/a0;->i0:Z

    invoke-virtual {v2}, Lx0/b;->g()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final Q0()V
    .locals 6

    iget-boolean v0, p0, Lg1/a0;->b0:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lg1/a0;->b0:Z

    iget-object v2, p0, Lg1/a0;->N:Lg1/M;

    iget-object v2, v2, Lg1/M;->a:Lg1/I;

    if-nez v0, :cond_1

    iget-object v0, v2, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->c:Lg1/u;

    invoke-virtual {v0}, Lg1/j0;->E1()V

    invoke-virtual {v2}, Lg1/I;->q()Z

    move-result v0

    const/4 v3, 0x6

    if-eqz v0, :cond_0

    invoke-static {v2, v1, v3}, Lg1/I;->X(Lg1/I;ZI)V

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lg1/I;->n0:Lg1/M;

    iget-boolean v0, v0, Lg1/M;->e:Z

    if-eqz v0, :cond_1

    invoke-static {v2, v1, v3}, Lg1/I;->V(Lg1/I;ZI)V

    :cond_1
    :goto_0
    iget-object v0, v2, Lg1/I;->m0:Lg1/f0;

    iget-object v1, v0, Lg1/f0;->d:Lg1/j0;

    iget-object v0, v0, Lg1/f0;->c:Lg1/u;

    iget-object v0, v0, Lg1/j0;->X:Lg1/j0;

    :goto_1
    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    if-eqz v1, :cond_3

    iget-boolean v3, v1, Lg1/j0;->p0:Z

    if-eqz v3, :cond_2

    invoke-virtual {v1}, Lg1/j0;->A1()V

    :cond_2
    iget-object v1, v1, Lg1/j0;->X:Lg1/j0;

    goto :goto_1

    :cond_3
    invoke-virtual {v2}, Lg1/I;->y()Lx0/b;

    move-result-object v0

    iget-object v1, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    const/4 v2, 0x0

    :goto_2
    if-ge v2, v0, :cond_5

    aget-object v3, v1, v2

    check-cast v3, Lg1/I;

    invoke-virtual {v3}, Lg1/I;->v()I

    move-result v4

    const v5, 0x7fffffff

    if-eq v4, v5, :cond_4

    iget-object v4, v3, Lg1/I;->n0:Lg1/M;

    iget-object v4, v4, Lg1/M;->p:Lg1/a0;

    invoke-virtual {v4}, Lg1/a0;->Q0()V

    invoke-static {v3}, Lg1/I;->Y(Lg1/I;)V

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_5
    return-void
.end method

.method public final T0()V
    .locals 14

    iget-boolean v0, p0, Lg1/a0;->b0:Z

    if-eqz v0, :cond_b

    const/4 v0, 0x0

    iput-boolean v0, p0, Lg1/a0;->b0:Z

    iget-object v1, p0, Lg1/a0;->N:Lg1/M;

    iget-object v2, v1, Lg1/M;->a:Lg1/I;

    iget-object v2, v2, Lg1/I;->m0:Lg1/f0;

    iget-object v3, v2, Lg1/f0;->d:Lg1/j0;

    iget-object v2, v2, Lg1/f0;->c:Lg1/u;

    iget-object v2, v2, Lg1/j0;->X:Lg1/j0;

    :goto_0
    invoke-static {v3, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    if-eqz v3, :cond_a

    const/high16 v4, 0x100000

    invoke-static {v4}, Lg1/k0;->g(I)Z

    move-result v5

    invoke-virtual {v3, v5}, Lg1/j0;->v1(Z)LH0/p;

    move-result-object v5

    if-eqz v5, :cond_9

    iget-object v5, v5, LH0/p;->I:LH0/p;

    iget v5, v5, LH0/p;->L:I

    and-int/2addr v5, v4

    if-eqz v5, :cond_9

    invoke-static {v4}, Lg1/k0;->g(I)Z

    move-result v5

    invoke-virtual {v3}, Lg1/j0;->t1()LH0/p;

    move-result-object v6

    if-eqz v5, :cond_0

    goto :goto_1

    :cond_0
    iget-object v6, v6, LH0/p;->M:LH0/p;

    if-nez v6, :cond_1

    goto :goto_6

    :cond_1
    :goto_1
    invoke-virtual {v3, v5}, Lg1/j0;->v1(Z)LH0/p;

    move-result-object v5

    :goto_2
    if-eqz v5, :cond_9

    iget v7, v5, LH0/p;->L:I

    and-int/2addr v7, v4

    if-eqz v7, :cond_9

    iget v7, v5, LH0/p;->K:I

    and-int/2addr v7, v4

    if-eqz v7, :cond_8

    const/4 v7, 0x0

    move-object v8, v5

    move-object v9, v7

    :goto_3
    if-eqz v8, :cond_8

    iget v10, v8, LH0/p;->K:I

    and-int/2addr v10, v4

    if-eqz v10, :cond_7

    instance-of v10, v8, Lg1/n;

    if-eqz v10, :cond_7

    move-object v10, v8

    check-cast v10, Lg1/n;

    iget-object v10, v10, Lg1/n;->X:LH0/p;

    move v11, v0

    :goto_4
    const/4 v12, 0x1

    if-eqz v10, :cond_6

    iget v13, v10, LH0/p;->K:I

    and-int/2addr v13, v4

    if-eqz v13, :cond_5

    add-int/lit8 v11, v11, 0x1

    if-ne v11, v12, :cond_2

    move-object v8, v10

    goto :goto_5

    :cond_2
    if-nez v9, :cond_3

    new-instance v9, Lx0/b;

    const/16 v12, 0x10

    new-array v12, v12, [LH0/p;

    invoke-direct {v9, v12}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_3
    if-eqz v8, :cond_4

    invoke-virtual {v9, v8}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v8, v7

    :cond_4
    invoke-virtual {v9, v10}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_5
    :goto_5
    iget-object v10, v10, LH0/p;->N:LH0/p;

    goto :goto_4

    :cond_6
    if-ne v11, v12, :cond_7

    goto :goto_3

    :cond_7
    invoke-static {v9}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v8

    goto :goto_3

    :cond_8
    if-eq v5, v6, :cond_9

    iget-object v5, v5, LH0/p;->N:LH0/p;

    goto :goto_2

    :cond_9
    :goto_6
    invoke-virtual {v3}, Lg1/j0;->K1()V

    iget-object v3, v3, Lg1/j0;->X:Lg1/j0;

    goto/16 :goto_0

    :cond_a
    iget-object v1, v1, Lg1/M;->a:Lg1/I;

    invoke-virtual {v1}, Lg1/I;->y()Lx0/b;

    move-result-object v1

    iget-object v2, v1, Lx0/b;->I:[Ljava/lang/Object;

    iget v1, v1, Lx0/b;->K:I

    :goto_7
    if-ge v0, v1, :cond_b

    aget-object v3, v2, v0

    check-cast v3, Lg1/I;

    iget-object v3, v3, Lg1/I;->n0:Lg1/M;

    iget-object v3, v3, Lg1/M;->p:Lg1/a0;

    invoke-virtual {v3}, Lg1/a0;->T0()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_b
    return-void
.end method

.method public final U()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lg1/a0;->a0:Ljava/lang/Object;

    return-object v0
.end method

.method public final V0()V
    .locals 8

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    iget v1, v0, Lg1/M;->l:I

    if-lez v1, :cond_2

    iget-object v0, v0, Lg1/M;->a:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->y()Lx0/b;

    move-result-object v0

    iget-object v1, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_2

    aget-object v4, v1, v3

    check-cast v4, Lg1/I;

    iget-object v5, v4, Lg1/I;->n0:Lg1/M;

    iget-boolean v6, v5, Lg1/M;->j:Z

    iget-object v7, v5, Lg1/M;->p:Lg1/a0;

    if-nez v6, :cond_0

    iget-boolean v5, v5, Lg1/M;->k:Z

    if-eqz v5, :cond_1

    :cond_0
    iget-boolean v5, v7, Lg1/a0;->e0:Z

    if-nez v5, :cond_1

    invoke-virtual {v4, v2}, Lg1/I;->W(Z)V

    :cond_1
    invoke-virtual {v7}, Lg1/a0;->V0()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final W0()V
    .locals 4

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    iget-object v1, v0, Lg1/M;->a:Lg1/I;

    const/4 v2, 0x7

    const/4 v3, 0x0

    invoke-static {v1, v3, v2}, Lg1/I;->X(Lg1/I;ZI)V

    iget-object v0, v0, Lg1/M;->a:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->u()Lg1/I;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v2, v0, Lg1/I;->j0:Lg1/G;

    sget-object v3, Lg1/G;->K:Lg1/G;

    if-ne v2, v3, :cond_2

    iget-object v2, v1, Lg1/I;->n0:Lg1/M;

    iget-object v2, v2, Lg1/M;->d:Lg1/E;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    if-eqz v2, :cond_1

    const/4 v3, 0x2

    if-eq v2, v3, :cond_0

    iget-object v1, v1, Lg1/I;->j0:Lg1/G;

    goto :goto_0

    :cond_0
    sget-object v1, Lg1/G;->J:Lg1/G;

    goto :goto_0

    :cond_1
    sget-object v1, Lg1/G;->I:Lg1/G;

    :goto_0
    iput-object v1, v0, Lg1/I;->j0:Lg1/G;

    :cond_2
    return-void
.end method

.method public final Y0()V
    .locals 7

    const/4 v0, 0x1

    iput-boolean v0, p0, Lg1/a0;->o0:Z

    iget-object v1, p0, Lg1/a0;->N:Lg1/M;

    iget-object v2, v1, Lg1/M;->a:Lg1/I;

    invoke-virtual {v2}, Lg1/I;->u()Lg1/I;

    move-result-object v2

    invoke-virtual {p0}, Lg1/a0;->p0()Lg1/u;

    move-result-object v3

    iget v3, v3, Lg1/j0;->i0:F

    iget-object v1, v1, Lg1/M;->a:Lg1/I;

    iget-object v4, v1, Lg1/I;->m0:Lg1/f0;

    iget-object v5, v4, Lg1/f0;->d:Lg1/j0;

    :goto_0
    iget-object v6, v4, Lg1/f0;->c:Lg1/u;

    if-eq v5, v6, :cond_0

    const-string v6, "null cannot be cast to non-null type androidx.compose.ui.node.LayoutModifierNodeCoordinator"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lg1/B;

    iget v6, v5, Lg1/j0;->i0:F

    add-float/2addr v3, v6

    iget-object v5, v5, Lg1/j0;->X:Lg1/j0;

    goto :goto_0

    :cond_0
    iget v4, p0, Lg1/a0;->n0:F

    cmpg-float v4, v3, v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    iput v3, p0, Lg1/a0;->n0:F

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lg1/I;->O()V

    :cond_2
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lg1/I;->B()V

    :cond_3
    :goto_1
    iget-boolean v3, p0, Lg1/a0;->b0:Z

    const/4 v4, 0x0

    if-nez v3, :cond_5

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lg1/I;->B()V

    :cond_4
    invoke-virtual {p0}, Lg1/a0;->Q0()V

    iget-boolean v1, p0, Lg1/a0;->O:Z

    if-eqz v1, :cond_6

    if-eqz v2, :cond_6

    invoke-virtual {v2, v4}, Lg1/I;->W(Z)V

    goto :goto_2

    :cond_5
    iget-object v1, v1, Lg1/I;->m0:Lg1/f0;

    iget-object v1, v1, Lg1/f0;->c:Lg1/u;

    invoke-virtual {v1}, Lg1/j0;->E1()V

    :cond_6
    :goto_2
    if-eqz v2, :cond_8

    iget-boolean v1, p0, Lg1/a0;->O:Z

    if-nez v1, :cond_9

    iget-object v1, v2, Lg1/I;->n0:Lg1/M;

    iget-object v2, v1, Lg1/M;->d:Lg1/E;

    sget-object v3, Lg1/E;->K:Lg1/E;

    if-ne v2, v3, :cond_9

    iget v2, p0, Lg1/a0;->Q:I

    const v3, 0x7fffffff

    if-ne v2, v3, :cond_7

    goto :goto_3

    :cond_7
    const-string v2, "Place was called on a node which was placed already"

    invoke-static {v2}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_3
    iget v2, v1, Lg1/M;->i:I

    iput v2, p0, Lg1/a0;->Q:I

    add-int/2addr v2, v0

    iput v2, v1, Lg1/M;->i:I

    goto :goto_4

    :cond_8
    iput v4, p0, Lg1/a0;->Q:I

    :cond_9
    :goto_4
    invoke-virtual {p0}, Lg1/a0;->H()V

    return-void
.end method

.method public final Z0(J)V
    .locals 5

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    iget-object v1, v0, Lg1/M;->d:Lg1/E;

    sget-object v2, Lg1/E;->M:Lg1/E;

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "layout state is not idle before measure starts"

    invoke-static {v1}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_0
    iput-wide p1, p0, Lg1/a0;->k0:J

    sget-object p1, Lg1/E;->I:Lg1/E;

    iput-object p1, v0, Lg1/M;->d:Lg1/E;

    const/4 p2, 0x0

    iput-boolean p2, p0, Lg1/a0;->d0:Z

    iget-object p2, v0, Lg1/M;->a:Lg1/I;

    invoke-static {p2}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v1

    check-cast v1, Lh1/v;

    invoke-virtual {v1}, Lh1/v;->getSnapshotObserver()Lg1/u0;

    move-result-object v1

    iget-object v3, v1, Lg1/u0;->c:Lg1/e;

    iget-object v4, p0, Lg1/a0;->l0:Lg1/Z;

    invoke-virtual {v1, p2, v3, v4}, Lg1/u0;->a(Lg1/t0;LK4/c;LK4/a;)V

    iget-object p2, v0, Lg1/M;->d:Lg1/E;

    if-ne p2, p1, :cond_1

    const/4 p1, 0x1

    iput-boolean p1, p0, Lg1/a0;->e0:Z

    iput-boolean p1, p0, Lg1/a0;->f0:Z

    iput-object v2, v0, Lg1/M;->d:Lg1/E;

    :cond_1
    return-void
.end method

.method public final a0(Z)V
    .locals 2

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v1

    iget-boolean v1, v1, Lg1/Q;->Q:Z

    if-eq p1, v1, :cond_0

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v0

    iput-boolean p1, v0, Lg1/Q;->Q:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lg1/a0;->u0:Z

    :cond_0
    return-void
.end method

.method public final a1(JFLK4/c;LR0/c;)V
    .locals 11

    move-object v0, p0

    move-wide v1, p1

    move v4, p3

    move-object v5, p4

    move-object/from16 v6, p5

    iget-object v7, v0, Lg1/a0;->N:Lg1/M;

    iget-object v3, v7, Lg1/M;->a:Lg1/I;

    iget-boolean v3, v3, Lg1/I;->x0:Z

    if-eqz v3, :cond_0

    const-string v3, "place is called on a deactivated node"

    invoke-static {v3}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_0
    sget-object v3, Lg1/E;->K:Lg1/E;

    iput-object v3, v7, Lg1/M;->d:Lg1/E;

    iput-wide v1, v0, Lg1/a0;->V:J

    iput v4, v0, Lg1/a0;->Y:F

    iput-object v5, v0, Lg1/a0;->W:LK4/c;

    iput-object v6, v0, Lg1/a0;->X:LR0/c;

    const/4 v3, 0x0

    iput-boolean v3, v0, Lg1/a0;->o0:Z

    iget-object v8, v7, Lg1/M;->a:Lg1/I;

    invoke-static {v8}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v9

    iget-boolean v10, v0, Lg1/a0;->e0:Z

    if-nez v10, :cond_1

    iget-boolean v10, v0, Lg1/a0;->b0:Z

    if-eqz v10, :cond_1

    invoke-virtual {v7}, Lg1/M;->a()Lg1/j0;

    move-result-object v3

    iget-wide v8, v3, Le1/X;->M:J

    invoke-static {p1, p2, v8, v9}, LD1/j;->d(JJ)J

    move-result-wide v8

    move-object v1, v3

    move-wide v2, v8

    move v4, p3

    move-object v5, p4

    move-object/from16 v6, p5

    invoke-virtual/range {v1 .. v6}, Lg1/j0;->I1(JFLK4/c;LR0/c;)V

    invoke-virtual {p0}, Lg1/a0;->Y0()V

    goto :goto_0

    :cond_1
    iget-object v10, v0, Lg1/a0;->g0:Lg1/J;

    iput-boolean v3, v10, Lg1/J;->g:Z

    invoke-virtual {v7, v3}, Lg1/M;->f(Z)V

    iput-object v5, v0, Lg1/a0;->p0:LK4/c;

    iput-wide v1, v0, Lg1/a0;->r0:J

    iput v4, v0, Lg1/a0;->s0:F

    iput-object v6, v0, Lg1/a0;->q0:LR0/c;

    check-cast v9, Lh1/v;

    invoke-virtual {v9}, Lh1/v;->getSnapshotObserver()Lg1/u0;

    move-result-object v1

    iget-object v2, v1, Lg1/u0;->f:Lg1/e;

    iget-object v3, v0, Lg1/a0;->t0:Lg1/Z;

    invoke-virtual {v1, v8, v2, v3}, Lg1/u0;->a(Lg1/t0;LK4/c;LK4/a;)V

    :goto_0
    sget-object v1, Lg1/E;->M:Lg1/E;

    iput-object v1, v7, Lg1/M;->d:Lg1/E;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lg1/a0;->S:Z

    return-void
.end method

.method public final b1(JFLK4/c;LR0/c;)V
    .locals 9

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    iget-object v1, v0, Lg1/M;->a:Lg1/I;

    const/4 v2, 0x1

    :try_start_0
    iput-boolean v2, p0, Lg1/a0;->c0:Z

    iget-wide v3, p0, Lg1/a0;->V:J

    invoke-static {p1, p2, v3, v4}, LD1/j;->b(JJ)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    iget-boolean v3, p0, Lg1/a0;->u0:Z

    if-eqz v3, :cond_3

    goto :goto_0

    :catchall_0
    move-exception p1

    goto/16 :goto_3

    :cond_0
    :goto_0
    iget-boolean v3, v0, Lg1/M;->k:Z

    if-nez v3, :cond_1

    iget-boolean v3, v0, Lg1/M;->j:Z

    if-nez v3, :cond_1

    iget-boolean v3, p0, Lg1/a0;->u0:Z

    if-eqz v3, :cond_2

    :cond_1
    iput-boolean v2, p0, Lg1/a0;->e0:Z

    iput-boolean v4, p0, Lg1/a0;->u0:Z

    :cond_2
    invoke-virtual {p0}, Lg1/a0;->V0()V

    :cond_3
    iget-object v3, v0, Lg1/M;->q:Lg1/W;

    if-eqz v3, :cond_9

    iget-object v5, v3, Lg1/W;->N:Lg1/M;

    iget-object v6, v5, Lg1/M;->a:Lg1/I;

    invoke-static {v6}, Lg1/f;->s(Lg1/I;)Z

    move-result v6

    if-eqz v6, :cond_4

    move v3, v2

    goto :goto_1

    :cond_4
    iget-object v3, v3, Lg1/W;->Z:Lg1/T;

    sget-object v6, Lg1/T;->K:Lg1/T;

    if-ne v3, v6, :cond_5

    iget-boolean v3, v5, Lg1/M;->b:Z

    if-nez v3, :cond_5

    iput-boolean v2, v5, Lg1/M;->c:Z

    :cond_5
    iget-boolean v3, v5, Lg1/M;->c:Z

    :goto_1
    if-ne v3, v2, :cond_9

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v3

    iget-object v3, v3, Lg1/j0;->Y:Lg1/j0;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v5, v0, Lg1/M;->a:Lg1/I;

    if-eqz v3, :cond_6

    :try_start_1
    iget-object v3, v3, Lg1/Q;->T:Le1/I;

    if-nez v3, :cond_7

    :cond_6
    invoke-static {v5}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v3

    check-cast v3, Lh1/v;

    invoke-virtual {v3}, Lh1/v;->getPlacementScope()Le1/W;

    move-result-object v3

    :cond_7
    iget-object v6, v0, Lg1/M;->q:Lg1/W;

    invoke-static {v6}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v5}, Lg1/I;->u()Lg1/I;

    move-result-object v5

    if-eqz v5, :cond_8

    iget-object v5, v5, Lg1/I;->n0:Lg1/M;

    iput v4, v5, Lg1/M;->h:I

    :cond_8
    const v5, 0x7fffffff

    iput v5, v6, Lg1/W;->Q:I

    const/16 v5, 0x20

    shr-long v7, p1, v5

    long-to-int v5, v7

    const-wide v7, 0xffffffffL

    and-long/2addr v7, p1

    long-to-int v7, v7

    invoke-static {v3, v6, v5, v7}, Le1/W;->B(Le1/W;Le1/X;II)V

    :cond_9
    iget-object v0, v0, Lg1/M;->q:Lg1/W;

    if-eqz v0, :cond_a

    iget-boolean v0, v0, Lg1/W;->T:Z

    if-nez v0, :cond_a

    goto :goto_2

    :cond_a
    move v2, v4

    :goto_2
    if-eqz v2, :cond_b

    const-string v0, "Error: Placement happened before lookahead."

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_b
    invoke-virtual/range {p0 .. p5}, Lg1/a0;->a1(JFLK4/c;LR0/c;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :goto_3
    invoke-virtual {v1, p1}, Lg1/I;->a0(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public final c()Lg1/J;
    .locals 1

    iget-object v0, p0, Lg1/a0;->g0:Lg1/J;

    return-object v0
.end method

.method public final c1(J)Z
    .locals 8

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    iget-object v1, v0, Lg1/M;->a:Lg1/I;

    iget-object v2, v0, Lg1/M;->a:Lg1/I;

    :try_start_0
    iget-boolean v3, v1, Lg1/I;->x0:Z

    if-eqz v3, :cond_0

    const-string v3, "measure is called on a deactivated node"

    invoke-static {v3}, Ld1/a;->a(Ljava/lang/String;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto/16 :goto_6

    :cond_0
    :goto_0
    invoke-static {v2}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v3

    invoke-virtual {v2}, Lg1/I;->u()Lg1/I;

    move-result-object v4

    iget-boolean v5, v2, Lg1/I;->l0:Z

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-nez v5, :cond_2

    if-eqz v4, :cond_1

    iget-boolean v4, v4, Lg1/I;->l0:Z

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    move v4, v7

    goto :goto_2

    :cond_2
    :goto_1
    move v4, v6

    :goto_2
    iput-boolean v4, v2, Lg1/I;->l0:Z

    invoke-virtual {v2}, Lg1/I;->q()Z

    move-result v4

    if-nez v4, :cond_4

    iget-wide v4, p0, Le1/X;->L:J

    invoke-static {v4, v5, p1, p2}, LD1/a;->b(JJ)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_3

    :cond_3
    check-cast v3, Lh1/v;

    invoke-virtual {v3, v2, v7}, Lh1/v;->j(Lg1/I;Z)V

    invoke-virtual {v2}, Lg1/I;->Z()V

    return v7

    :cond_4
    :goto_3
    iget-object v3, p0, Lg1/a0;->g0:Lg1/J;

    iput-boolean v7, v3, Lg1/J;->f:Z

    invoke-virtual {v2}, Lg1/I;->y()Lx0/b;

    move-result-object v2

    iget-object v3, v2, Lx0/b;->I:[Ljava/lang/Object;

    iget v2, v2, Lx0/b;->K:I

    move v4, v7

    :goto_4
    if-ge v4, v2, :cond_5

    aget-object v5, v3, v4

    check-cast v5, Lg1/I;

    iget-object v5, v5, Lg1/I;->n0:Lg1/M;

    iget-object v5, v5, Lg1/M;->p:Lg1/a0;

    iget-object v5, v5, Lg1/a0;->g0:Lg1/J;

    iput-boolean v7, v5, Lg1/J;->c:Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_5
    iput-boolean v6, p0, Lg1/a0;->R:Z

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v2

    iget-wide v2, v2, Le1/X;->K:J

    invoke-virtual {p0, p1, p2}, Le1/X;->N0(J)V

    invoke-virtual {p0, p1, p2}, Lg1/a0;->Z0(J)V

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object p1

    iget-wide p1, p1, Le1/X;->K:J

    invoke-static {p1, p2, v2, v3}, LD1/l;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object p1

    iget p1, p1, Le1/X;->I:I

    iget p2, p0, Le1/X;->I:I

    if-ne p1, p2, :cond_7

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object p1

    iget p1, p1, Le1/X;->J:I

    iget p2, p0, Le1/X;->J:I

    if-eq p1, p2, :cond_6

    goto :goto_5

    :cond_6
    move v6, v7

    :cond_7
    :goto_5
    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object p1

    iget p1, p1, Le1/X;->I:I

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object p2

    iget p2, p2, Le1/X;->J:I

    int-to-long v2, p1

    const/16 p1, 0x20

    shl-long/2addr v2, p1

    int-to-long p1, p2

    const-wide v4, 0xffffffffL

    and-long/2addr p1, v4

    or-long/2addr p1, v2

    invoke-virtual {p0, p1, p2}, Le1/X;->M0(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v6

    :goto_6
    invoke-virtual {v1, p1}, Lg1/I;->a0(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public final m0(I)I
    .locals 2

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    iget-object v1, v0, Lg1/M;->a:Lg1/I;

    invoke-static {v1}, Lg1/f;->s(Lg1/I;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v0, v0, Lg1/M;->q:Lg1/W;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Lg1/W;->m0(I)I

    move-result p1

    return p1

    :cond_0
    invoke-virtual {p0}, Lg1/a0;->W0()V

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v0

    invoke-interface {v0, p1}, Le1/K;->m0(I)I

    move-result p1

    return p1
.end method

.method public final p0()Lg1/u;
    .locals 1

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    iget-object v0, v0, Lg1/M;->a:Lg1/I;

    iget-object v0, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->c:Lg1/u;

    return-object v0
.end method

.method public final q(J)Le1/X;
    .locals 4

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    iget-object v1, v0, Lg1/M;->a:Lg1/I;

    iget-object v2, v1, Lg1/I;->j0:Lg1/G;

    sget-object v3, Lg1/G;->K:Lg1/G;

    if-ne v2, v3, :cond_0

    invoke-virtual {v1}, Lg1/I;->d()V

    :cond_0
    iget-object v1, v0, Lg1/M;->a:Lg1/I;

    invoke-static {v1}, Lg1/f;->s(Lg1/I;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, v0, Lg1/M;->q:Lg1/W;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iput-object v3, v1, Lg1/W;->R:Lg1/G;

    invoke-virtual {v1, p1, p2}, Lg1/W;->q(J)Le1/X;

    :cond_1
    iget-object v0, v0, Lg1/M;->a:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->u()Lg1/I;

    move-result-object v1

    if-eqz v1, :cond_6

    iget-object v2, p0, Lg1/a0;->T:Lg1/G;

    if-eq v2, v3, :cond_3

    iget-boolean v0, v0, Lg1/I;->l0:Z

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    const-string v0, "measure() may not be called multiple times on the same Measurable. If you want to get the content size of the Measurable before calculating the final constraints, please use methods like minIntrinsicWidth()/maxIntrinsicWidth() and minIntrinsicHeight()/maxIntrinsicHeight()"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_3
    :goto_0
    iget-object v0, v1, Lg1/I;->n0:Lg1/M;

    iget-object v1, v0, Lg1/M;->d:Lg1/E;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-eqz v1, :cond_5

    const/4 v2, 0x2

    if-ne v1, v2, :cond_4

    sget-object v0, Lg1/G;->J:Lg1/G;

    goto :goto_1

    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Measurable could be only measured from the parent\'s measure or layout block. Parents state is "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lg1/M;->d:Lg1/E;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    sget-object v0, Lg1/G;->I:Lg1/G;

    :goto_1
    iput-object v0, p0, Lg1/a0;->T:Lg1/G;

    goto :goto_2

    :cond_6
    iput-object v3, p0, Lg1/a0;->T:Lg1/G;

    :goto_2
    invoke-virtual {p0, p1, p2}, Lg1/a0;->c1(J)Z

    return-object p0
.end method

.method public final requestLayout()V
    .locals 2

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    iget-object v0, v0, Lg1/M;->a:Lg1/I;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lg1/I;->W(Z)V

    return-void
.end method

.method public final v0()V
    .locals 3

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    iget-object v0, v0, Lg1/M;->a:Lg1/I;

    const/4 v1, 0x7

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lg1/I;->X(Lg1/I;ZI)V

    return-void
.end method

.method public final x0(I)I
    .locals 2

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    iget-object v1, v0, Lg1/M;->a:Lg1/I;

    invoke-static {v1}, Lg1/f;->s(Lg1/I;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v0, v0, Lg1/M;->q:Lg1/W;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Lg1/W;->x0(I)I

    move-result p1

    return p1

    :cond_0
    invoke-virtual {p0}, Lg1/a0;->W0()V

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v0

    invoke-interface {v0, p1}, Le1/K;->x0(I)I

    move-result p1

    return p1
.end method

.method public final y(I)I
    .locals 2

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    iget-object v1, v0, Lg1/M;->a:Lg1/I;

    invoke-static {v1}, Lg1/f;->s(Lg1/I;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v0, v0, Lg1/M;->q:Lg1/W;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Lg1/W;->y(I)I

    move-result p1

    return p1

    :cond_0
    invoke-virtual {p0}, Lg1/a0;->W0()V

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v0

    invoke-interface {v0, p1}, Le1/K;->y(I)I

    move-result p1

    return p1
.end method

.method public final z0(I)I
    .locals 2

    iget-object v0, p0, Lg1/a0;->N:Lg1/M;

    iget-object v1, v0, Lg1/M;->a:Lg1/I;

    invoke-static {v1}, Lg1/f;->s(Lg1/I;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v0, v0, Lg1/M;->q:Lg1/W;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Lg1/W;->z0(I)I

    move-result p1

    return p1

    :cond_0
    invoke-virtual {p0}, Lg1/a0;->W0()V

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v0

    invoke-interface {v0, p1}, Le1/K;->z0(I)I

    move-result p1

    return p1
.end method
