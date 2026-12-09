.class public final Lg1/W;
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

.field public R:Lg1/G;

.field public S:Z

.field public T:Z

.field public U:Z

.field public V:LD1/a;

.field public W:J

.field public X:LK4/c;

.field public Y:LR0/c;

.field public Z:Lg1/T;

.field public final a0:Lg1/J;

.field public final b0:Lx0/b;

.field public c0:Z

.field public d0:Z

.field public e0:Z

.field public f0:Ljava/lang/Object;

.field public g0:Z


# direct methods
.method public constructor <init>(Lg1/M;)V
    .locals 2

    invoke-direct {p0}, Le1/X;-><init>()V

    iput-object p1, p0, Lg1/W;->N:Lg1/M;

    const v0, 0x7fffffff

    iput v0, p0, Lg1/W;->P:I

    iput v0, p0, Lg1/W;->Q:I

    sget-object v0, Lg1/G;->K:Lg1/G;

    iput-object v0, p0, Lg1/W;->R:Lg1/G;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lg1/W;->W:J

    sget-object v0, Lg1/T;->K:Lg1/T;

    iput-object v0, p0, Lg1/W;->Z:Lg1/T;

    new-instance v0, Lg1/J;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lg1/J;-><init>(Lg1/a;I)V

    iput-object v0, p0, Lg1/W;->a0:Lg1/J;

    new-instance v0, Lx0/b;

    const/16 v1, 0x10

    new-array v1, v1, [Lg1/W;

    invoke-direct {v0, v1}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object v0, p0, Lg1/W;->b0:Lx0/b;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lg1/W;->c0:Z

    iput-boolean v0, p0, Lg1/W;->e0:Z

    iget-object p1, p1, Lg1/M;->p:Lg1/a0;

    iget-object p1, p1, Lg1/a0;->a0:Ljava/lang/Object;

    iput-object p1, p0, Lg1/W;->f0:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final A0(Le1/l;)I
    .locals 6

    iget-object v0, p0, Lg1/W;->N:Lg1/M;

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
    sget-object v3, Lg1/E;->J:Lg1/E;

    iget-object v4, p0, Lg1/W;->a0:Lg1/J;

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
    sget-object v1, Lg1/E;->L:Lg1/E;

    if-ne v2, v1, :cond_3

    iput-boolean v5, v4, Lg1/J;->d:Z

    :cond_3
    :goto_1
    iput-boolean v5, p0, Lg1/W;->S:Z

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v0

    invoke-virtual {v0}, Lg1/j0;->r1()Lg1/S;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Lg1/Q;->A0(Le1/l;)I

    move-result p1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lg1/W;->S:Z

    return p1
.end method

.method public final C0()I
    .locals 1

    iget-object v0, p0, Lg1/W;->N:Lg1/M;

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v0

    invoke-virtual {v0}, Lg1/j0;->r1()Lg1/S;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v0}, Le1/X;->C0()I

    move-result v0

    return v0
.end method

.method public final F0()I
    .locals 1

    iget-object v0, p0, Lg1/W;->N:Lg1/M;

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v0

    invoke-virtual {v0}, Lg1/j0;->r1()Lg1/S;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v0}, Le1/X;->F0()I

    move-result v0

    return v0
.end method

.method public final G()Lg1/a;
    .locals 1

    iget-object v0, p0, Lg1/W;->N:Lg1/M;

    iget-object v0, v0, Lg1/M;->a:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, v0, Lg1/I;->n0:Lg1/M;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lg1/M;->q:Lg1/W;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public final H()V
    .locals 12

    const/4 v0, 0x1

    iput-boolean v0, p0, Lg1/W;->d0:Z

    iget-object v1, p0, Lg1/W;->a0:Lg1/J;

    invoke-virtual {v1}, Lg1/J;->h()V

    iget-object v2, p0, Lg1/W;->N:Lg1/M;

    iget-boolean v3, v2, Lg1/M;->f:Z

    const/4 v4, 0x0

    iget-object v5, v2, Lg1/M;->a:Lg1/I;

    if-eqz v3, :cond_2

    invoke-virtual {v5}, Lg1/I;->y()Lx0/b;

    move-result-object v3

    iget-object v6, v3, Lx0/b;->I:[Ljava/lang/Object;

    iget v3, v3, Lx0/b;->K:I

    move v7, v4

    :goto_0
    if-ge v7, v3, :cond_2

    aget-object v8, v6, v7

    check-cast v8, Lg1/I;

    iget-object v9, v8, Lg1/I;->n0:Lg1/M;

    iget-boolean v9, v9, Lg1/M;->e:Z

    if-eqz v9, :cond_1

    invoke-virtual {v8}, Lg1/I;->s()Lg1/G;

    move-result-object v9

    sget-object v10, Lg1/G;->I:Lg1/G;

    if-ne v9, v10, :cond_1

    iget-object v8, v8, Lg1/I;->n0:Lg1/M;

    iget-object v9, v8, Lg1/M;->q:Lg1/W;

    invoke-static {v9}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v8, v8, Lg1/M;->q:Lg1/W;

    if-eqz v8, :cond_0

    iget-object v8, v8, Lg1/W;->V:LD1/a;

    goto :goto_1

    :cond_0
    const/4 v8, 0x0

    :goto_1
    invoke-static {v8}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-wide v10, v8, LD1/a;->a:J

    invoke-virtual {v9, v10, v11}, Lg1/W;->Z0(J)Z

    move-result v8

    if-eqz v8, :cond_1

    const/4 v8, 0x7

    invoke-static {v5, v4, v8}, Lg1/I;->V(Lg1/I;ZI)V

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lg1/W;->p0()Lg1/u;

    move-result-object v3

    iget-object v3, v3, Lg1/u;->y0:Lg1/t;

    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-boolean v6, v2, Lg1/M;->g:Z

    if-nez v6, :cond_3

    iget-boolean v6, p0, Lg1/W;->S:Z

    if-nez v6, :cond_6

    iget-boolean v6, v3, Lg1/Q;->S:Z

    if-nez v6, :cond_6

    iget-boolean v6, v2, Lg1/M;->f:Z

    if-eqz v6, :cond_6

    :cond_3
    iput-boolean v4, v2, Lg1/M;->f:Z

    iget-object v6, v2, Lg1/M;->d:Lg1/E;

    sget-object v7, Lg1/E;->L:Lg1/E;

    iput-object v7, v2, Lg1/M;->d:Lg1/E;

    invoke-static {v5}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v7

    invoke-virtual {v2, v4}, Lg1/M;->i(Z)V

    check-cast v7, Lh1/v;

    invoke-virtual {v7}, Lh1/v;->getSnapshotObserver()Lg1/u0;

    move-result-object v7

    new-instance v8, LL0/c;

    const/4 v9, 0x4

    invoke-direct {v8, p0, v9, v3}, LL0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v9, v5, Lg1/I;->O:Lg1/I;

    if-eqz v9, :cond_4

    iget-object v9, v7, Lg1/u0;->h:Lg1/e;

    invoke-virtual {v7, v5, v9, v8}, Lg1/u0;->a(Lg1/t0;LK4/c;LK4/a;)V

    goto :goto_2

    :cond_4
    iget-object v9, v7, Lg1/u0;->e:Lg1/e;

    invoke-virtual {v7, v5, v9, v8}, Lg1/u0;->a(Lg1/t0;LK4/c;LK4/a;)V

    :goto_2
    iput-object v6, v2, Lg1/M;->d:Lg1/E;

    iget-boolean v5, v2, Lg1/M;->m:Z

    if-eqz v5, :cond_5

    iget-boolean v3, v3, Lg1/Q;->S:Z

    if-eqz v3, :cond_5

    invoke-virtual {p0}, Lg1/W;->requestLayout()V

    :cond_5
    iput-boolean v4, v2, Lg1/M;->g:Z

    :cond_6
    iget-boolean v2, v1, Lg1/J;->d:Z

    if-eqz v2, :cond_7

    iput-boolean v0, v1, Lg1/J;->e:Z

    :cond_7
    iget-boolean v0, v1, Lg1/J;->b:Z

    if-eqz v0, :cond_8

    invoke-virtual {v1}, Lg1/J;->e()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {v1}, Lg1/J;->g()V

    :cond_8
    iput-boolean v4, p0, Lg1/W;->d0:Z

    return-void
.end method

.method public final H0(JFLK4/c;)V
    .locals 0

    const/4 p3, 0x0

    invoke-virtual {p0, p1, p2, p4, p3}, Lg1/W;->Y0(JLK4/c;LR0/c;)V

    return-void
.end method

.method public final I0(JFLR0/c;)V
    .locals 0

    const/4 p3, 0x0

    invoke-virtual {p0, p1, p2, p3, p4}, Lg1/W;->Y0(JLK4/c;LR0/c;)V

    return-void
.end method

.method public final M(LG1/e;)V
    .locals 4

    iget-object v0, p0, Lg1/W;->N:Lg1/M;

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

    iget-object v3, v3, Lg1/M;->q:Lg1/W;

    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {p1, v3}, LG1/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final N()Z
    .locals 2

    iget-object v0, p0, Lg1/W;->Z:Lg1/T;

    sget-object v1, Lg1/T;->K:Lg1/T;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final P0(Z)V
    .locals 4

    iget-object v0, p0, Lg1/W;->N:Lg1/M;

    if-eqz p1, :cond_0

    iget-boolean v1, v0, Lg1/M;->c:Z

    if-nez v1, :cond_1

    :cond_0
    if-nez p1, :cond_2

    iget-boolean p1, v0, Lg1/M;->c:Z

    if-nez p1, :cond_2

    :cond_1
    return-void

    :cond_2
    sget-object p1, Lg1/T;->K:Lg1/T;

    iput-object p1, p0, Lg1/W;->Z:Lg1/T;

    iget-object p1, v0, Lg1/M;->a:Lg1/I;

    invoke-virtual {p1}, Lg1/I;->y()Lx0/b;

    move-result-object p1

    iget-object v0, p1, Lx0/b;->I:[Ljava/lang/Object;

    iget p1, p1, Lx0/b;->K:I

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_3

    aget-object v2, v0, v1

    check-cast v2, Lg1/I;

    iget-object v2, v2, Lg1/I;->n0:Lg1/M;

    iget-object v2, v2, Lg1/M;->q:Lg1/W;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lg1/W;->P0(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public final Q0()V
    .locals 7

    iget-object v0, p0, Lg1/W;->Z:Lg1/T;

    iget-object v1, p0, Lg1/W;->N:Lg1/M;

    iget-boolean v2, v1, Lg1/M;->c:Z

    sget-object v3, Lg1/T;->I:Lg1/T;

    if-eqz v2, :cond_0

    sget-object v2, Lg1/T;->J:Lg1/T;

    iput-object v2, p0, Lg1/W;->Z:Lg1/T;

    goto :goto_0

    :cond_0
    iput-object v3, p0, Lg1/W;->Z:Lg1/T;

    :goto_0
    iget-object v2, v1, Lg1/M;->a:Lg1/I;

    if-eq v0, v3, :cond_1

    iget-boolean v0, v1, Lg1/M;->e:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x6

    const/4 v1, 0x1

    invoke-static {v2, v1, v0}, Lg1/I;->V(Lg1/I;ZI)V

    :cond_1
    invoke-virtual {v2}, Lg1/I;->y()Lx0/b;

    move-result-object v0

    iget-object v1, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v0, :cond_4

    aget-object v3, v1, v2

    check-cast v3, Lg1/I;

    iget-object v4, v3, Lg1/I;->n0:Lg1/M;

    iget-object v4, v4, Lg1/M;->q:Lg1/W;

    if-eqz v4, :cond_3

    iget v5, v4, Lg1/W;->Q:I

    const v6, 0x7fffffff

    if-eq v5, v6, :cond_2

    invoke-virtual {v4}, Lg1/W;->Q0()V

    invoke-static {v3}, Lg1/I;->Y(Lg1/I;)V

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Error: Child node\'s lookahead pass delegate cannot be null when in a lookahead scope."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    return-void
.end method

.method public final T0()V
    .locals 7

    iget-object v0, p0, Lg1/W;->N:Lg1/M;

    iget v1, v0, Lg1/M;->o:I

    if-lez v1, :cond_3

    iget-object v0, v0, Lg1/M;->a:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->y()Lx0/b;

    move-result-object v0

    iget-object v1, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_3

    aget-object v4, v1, v3

    check-cast v4, Lg1/I;

    iget-object v5, v4, Lg1/I;->n0:Lg1/M;

    iget-boolean v6, v5, Lg1/M;->m:Z

    if-nez v6, :cond_0

    iget-boolean v6, v5, Lg1/M;->n:Z

    if-eqz v6, :cond_1

    :cond_0
    iget-boolean v6, v5, Lg1/M;->f:Z

    if-nez v6, :cond_1

    invoke-virtual {v4, v2}, Lg1/I;->U(Z)V

    :cond_1
    iget-object v4, v5, Lg1/M;->q:Lg1/W;

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Lg1/W;->T0()V

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public final U()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lg1/W;->f0:Ljava/lang/Object;

    return-object v0
.end method

.method public final V0()V
    .locals 4

    iget-object v0, p0, Lg1/W;->N:Lg1/M;

    iget-object v1, v0, Lg1/M;->a:Lg1/I;

    const/4 v2, 0x7

    const/4 v3, 0x0

    invoke-static {v1, v3, v2}, Lg1/I;->V(Lg1/I;ZI)V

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

.method public final W0()V
    .locals 6

    const/4 v0, 0x1

    iput-boolean v0, p0, Lg1/W;->g0:Z

    iget-object v1, p0, Lg1/W;->N:Lg1/M;

    iget-object v2, v1, Lg1/M;->a:Lg1/I;

    invoke-virtual {v2}, Lg1/I;->u()Lg1/I;

    move-result-object v2

    iget-object v3, p0, Lg1/W;->Z:Lg1/T;

    sget-object v4, Lg1/T;->I:Lg1/T;

    const/4 v5, 0x0

    if-eq v3, v4, :cond_0

    iget-boolean v4, v1, Lg1/M;->c:Z

    if-eqz v4, :cond_1

    :cond_0
    sget-object v4, Lg1/T;->J:Lg1/T;

    if-eq v3, v4, :cond_2

    iget-boolean v1, v1, Lg1/M;->c:Z

    if-eqz v1, :cond_2

    :cond_1
    invoke-virtual {p0}, Lg1/W;->Q0()V

    iget-boolean v1, p0, Lg1/W;->O:Z

    if-eqz v1, :cond_2

    if-eqz v2, :cond_2

    invoke-virtual {v2, v5}, Lg1/I;->U(Z)V

    :cond_2
    if-eqz v2, :cond_5

    iget-boolean v1, p0, Lg1/W;->O:Z

    if-nez v1, :cond_6

    iget-object v1, v2, Lg1/I;->n0:Lg1/M;

    iget-object v2, v1, Lg1/M;->d:Lg1/E;

    sget-object v3, Lg1/E;->K:Lg1/E;

    if-eq v2, v3, :cond_3

    sget-object v3, Lg1/E;->L:Lg1/E;

    if-ne v2, v3, :cond_6

    :cond_3
    iget v2, p0, Lg1/W;->Q:I

    const v3, 0x7fffffff

    if-ne v2, v3, :cond_4

    goto :goto_0

    :cond_4
    const-string v2, "Place was called on a node which was placed already"

    invoke-static {v2}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_0
    iget v2, v1, Lg1/M;->h:I

    iput v2, p0, Lg1/W;->Q:I

    add-int/2addr v2, v0

    iput v2, v1, Lg1/M;->h:I

    goto :goto_1

    :cond_5
    iput v5, p0, Lg1/W;->Q:I

    :cond_6
    :goto_1
    invoke-virtual {p0}, Lg1/W;->H()V

    return-void
.end method

.method public final Y0(JLK4/c;LR0/c;)V
    .locals 9

    iget-object v0, p0, Lg1/W;->N:Lg1/M;

    iget-object v1, v0, Lg1/M;->a:Lg1/I;

    iget-object v2, v0, Lg1/M;->a:Lg1/I;

    const/4 v3, 0x0

    :try_start_0
    invoke-virtual {v1}, Lg1/I;->u()Lg1/I;

    move-result-object v4

    if-eqz v4, :cond_0

    iget-object v4, v4, Lg1/I;->n0:Lg1/M;

    iget-object v4, v4, Lg1/M;->d:Lg1/E;

    goto :goto_0

    :cond_0
    move-object v4, v3

    :goto_0
    sget-object v5, Lg1/E;->L:Lg1/E;

    const/4 v6, 0x0

    if-ne v4, v5, :cond_1

    iput-boolean v6, v0, Lg1/M;->c:Z

    :cond_1
    iget-boolean v4, v2, Lg1/I;->x0:Z

    if-eqz v4, :cond_2

    const-string v4, "place is called on a deactivated node"

    invoke-static {v4}, Ld1/a;->a(Ljava/lang/String;)V

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_3

    :cond_2
    :goto_1
    iput-object v5, v0, Lg1/M;->d:Lg1/E;

    const/4 v4, 0x1

    iput-boolean v4, p0, Lg1/W;->T:Z

    iput-boolean v6, p0, Lg1/W;->g0:Z

    iget-wide v7, p0, Lg1/W;->W:J

    invoke-static {p1, p2, v7, v8}, LD1/j;->b(JJ)Z

    move-result v5

    if-nez v5, :cond_5

    iget-boolean v5, v0, Lg1/M;->n:Z

    if-nez v5, :cond_3

    iget-boolean v5, v0, Lg1/M;->m:Z

    if-eqz v5, :cond_4

    :cond_3
    iput-boolean v4, v0, Lg1/M;->f:Z

    :cond_4
    invoke-virtual {p0}, Lg1/W;->T0()V

    :cond_5
    invoke-static {v2}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v4

    iget-boolean v5, v0, Lg1/M;->f:Z

    if-nez v5, :cond_6

    invoke-virtual {p0}, Lg1/W;->N()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v2

    invoke-virtual {v2}, Lg1/j0;->r1()Lg1/S;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-wide v4, v2, Le1/X;->M:J

    invoke-static {p1, p2, v4, v5}, LD1/j;->d(JJ)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lg1/S;->k1(J)V

    invoke-virtual {p0}, Lg1/W;->W0()V

    goto :goto_2

    :cond_6
    invoke-virtual {v0, v6}, Lg1/M;->h(Z)V

    iget-object v5, p0, Lg1/W;->a0:Lg1/J;

    iput-boolean v6, v5, Lg1/J;->g:Z

    move-object v5, v4

    check-cast v5, Lh1/v;

    invoke-virtual {v5}, Lh1/v;->getSnapshotObserver()Lg1/u0;

    move-result-object v5

    new-instance v6, Lg1/V;

    invoke-direct {v6, p0, v4, p1, p2}, Lg1/V;-><init>(Lg1/W;Lg1/s0;J)V

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v2, Lg1/I;->O:Lg1/I;

    if-eqz v4, :cond_7

    iget-object v4, v5, Lg1/u0;->g:Lg1/e;

    invoke-virtual {v5, v2, v4, v6}, Lg1/u0;->a(Lg1/t0;LK4/c;LK4/a;)V

    goto :goto_2

    :cond_7
    iget-object v4, v5, Lg1/u0;->f:Lg1/e;

    invoke-virtual {v5, v2, v4, v6}, Lg1/u0;->a(Lg1/t0;LK4/c;LK4/a;)V

    :goto_2
    iput-wide p1, p0, Lg1/W;->W:J

    iput-object p3, p0, Lg1/W;->X:LK4/c;

    iput-object p4, p0, Lg1/W;->Y:LR0/c;

    sget-object p1, Lg1/E;->M:Lg1/E;

    iput-object p1, v0, Lg1/M;->d:Lg1/E;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :goto_3
    invoke-virtual {v1, p1}, Lg1/I;->a0(Ljava/lang/Throwable;)V

    throw v3
.end method

.method public final Z0(J)Z
    .locals 12

    iget-object v0, p0, Lg1/W;->N:Lg1/M;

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

    goto/16 :goto_9

    :cond_0
    :goto_0
    invoke-virtual {v2}, Lg1/I;->u()Lg1/I;

    move-result-object v3

    iget-boolean v4, v2, Lg1/I;->l0:Z

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez v4, :cond_2

    if-eqz v3, :cond_1

    iget-boolean v3, v3, Lg1/I;->l0:Z

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move v3, v6

    goto :goto_2

    :cond_2
    :goto_1
    move v3, v5

    :goto_2
    iput-boolean v3, v2, Lg1/I;->l0:Z

    iget-object v3, v2, Lg1/I;->n0:Lg1/M;

    iget-boolean v3, v3, Lg1/M;->e:Z

    if-nez v3, :cond_6

    iget-object v3, p0, Lg1/W;->V:LD1/a;

    if-nez v3, :cond_3

    move v3, v6

    goto :goto_3

    :cond_3
    iget-wide v3, v3, LD1/a;->a:J

    invoke-static {v3, v4, p1, p2}, LD1/a;->b(JJ)Z

    move-result v3

    :goto_3
    if-nez v3, :cond_4

    goto :goto_4

    :cond_4
    iget-object p1, v2, Lg1/I;->U:Lh1/v;

    if-eqz p1, :cond_5

    invoke-virtual {p1, v2, v5}, Lh1/v;->j(Lg1/I;Z)V

    :cond_5
    invoke-virtual {v2}, Lg1/I;->Z()V

    return v6

    :cond_6
    :goto_4
    new-instance v3, LD1/a;

    invoke-direct {v3, p1, p2}, LD1/a;-><init>(J)V

    iput-object v3, p0, Lg1/W;->V:LD1/a;

    invoke-virtual {p0, p1, p2}, Le1/X;->N0(J)V

    iget-object v3, p0, Lg1/W;->a0:Lg1/J;

    iput-boolean v6, v3, Lg1/J;->f:Z

    invoke-virtual {v2}, Lg1/I;->y()Lx0/b;

    move-result-object v2

    iget-object v3, v2, Lx0/b;->I:[Ljava/lang/Object;

    iget v2, v2, Lx0/b;->K:I

    move v4, v6

    :goto_5
    if-ge v4, v2, :cond_7

    aget-object v7, v3, v4

    check-cast v7, Lg1/I;

    iget-object v7, v7, Lg1/I;->n0:Lg1/M;

    iget-object v7, v7, Lg1/M;->q:Lg1/W;

    invoke-static {v7}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v7, v7, Lg1/W;->a0:Lg1/J;

    iput-boolean v6, v7, Lg1/J;->c:Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_7
    iget-boolean v2, p0, Lg1/W;->U:Z

    const-wide v3, 0xffffffffL

    const/16 v7, 0x20

    if-eqz v2, :cond_8

    iget-wide v8, p0, Le1/X;->K:J

    goto :goto_6

    :cond_8
    const/high16 v2, -0x80000000

    int-to-long v8, v2

    shl-long v10, v8, v7

    and-long/2addr v8, v3

    or-long/2addr v8, v10

    :goto_6
    iput-boolean v5, p0, Lg1/W;->U:Z

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v2

    invoke-virtual {v2}, Lg1/j0;->r1()Lg1/S;

    move-result-object v2

    if-eqz v2, :cond_9

    move v10, v5

    goto :goto_7

    :cond_9
    move v10, v6

    :goto_7
    if-nez v10, :cond_a

    const-string v10, "Lookahead result from lookaheadRemeasure cannot be null"

    invoke-static {v10}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_a
    invoke-virtual {v0, p1, p2}, Lg1/M;->c(J)V

    iget p1, v2, Le1/X;->I:I

    iget p2, v2, Le1/X;->J:I

    int-to-long v10, p1

    shl-long/2addr v10, v7

    int-to-long p1, p2

    and-long/2addr p1, v3

    or-long/2addr p1, v10

    invoke-virtual {p0, p1, p2}, Le1/X;->M0(J)V

    shr-long p1, v8, v7

    long-to-int p1, p1

    iget p2, v2, Le1/X;->I:I

    if-ne p1, p2, :cond_c

    and-long p1, v8, v3

    long-to-int p1, p1

    iget p2, v2, Le1/X;->J:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eq p1, p2, :cond_b

    goto :goto_8

    :cond_b
    move v5, v6

    :cond_c
    :goto_8
    return v5

    :goto_9
    invoke-virtual {v1, p1}, Lg1/I;->a0(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public final a0(Z)V
    .locals 3

    iget-object v0, p0, Lg1/W;->N:Lg1/M;

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v1

    invoke-virtual {v1}, Lg1/j0;->r1()Lg1/S;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-boolean v1, v1, Lg1/Q;->Q:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v0

    invoke-virtual {v0}, Lg1/j0;->r1()Lg1/S;

    move-result-object v0

    if-eqz v0, :cond_1

    iput-boolean p1, v0, Lg1/Q;->Q:Z

    :cond_1
    return-void
.end method

.method public final c()Lg1/J;
    .locals 1

    iget-object v0, p0, Lg1/W;->a0:Lg1/J;

    return-object v0
.end method

.method public final m0(I)I
    .locals 1

    invoke-virtual {p0}, Lg1/W;->V0()V

    iget-object v0, p0, Lg1/W;->N:Lg1/M;

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v0

    invoke-virtual {v0}, Lg1/j0;->r1()Lg1/S;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, p1}, Le1/K;->m0(I)I

    move-result p1

    return p1
.end method

.method public final p0()Lg1/u;
    .locals 1

    iget-object v0, p0, Lg1/W;->N:Lg1/M;

    iget-object v0, v0, Lg1/M;->a:Lg1/I;

    iget-object v0, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->c:Lg1/u;

    return-object v0
.end method

.method public final q(J)Le1/X;
    .locals 5

    iget-object v0, p0, Lg1/W;->N:Lg1/M;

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
    sget-object v3, Lg1/E;->J:Lg1/E;

    if-eq v1, v3, :cond_2

    iget-object v1, v0, Lg1/M;->a:Lg1/I;

    invoke-virtual {v1}, Lg1/I;->u()Lg1/I;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, v1, Lg1/I;->n0:Lg1/M;

    iget-object v2, v1, Lg1/M;->d:Lg1/E;

    :cond_1
    sget-object v1, Lg1/E;->L:Lg1/E;

    if-ne v2, v1, :cond_3

    :cond_2
    const/4 v1, 0x0

    iput-boolean v1, v0, Lg1/M;->b:Z

    :cond_3
    iget-object v1, v0, Lg1/M;->a:Lg1/I;

    invoke-virtual {v1}, Lg1/I;->u()Lg1/I;

    move-result-object v2

    if-eqz v2, :cond_9

    iget-object v3, p0, Lg1/W;->R:Lg1/G;

    sget-object v4, Lg1/G;->K:Lg1/G;

    if-eq v3, v4, :cond_5

    iget-boolean v1, v1, Lg1/I;->l0:Z

    if-eqz v1, :cond_4

    goto :goto_1

    :cond_4
    const-string v1, "measure() may not be called multiple times on the same Measurable. If you want to get the content size of the Measurable before calculating the final constraints, please use methods like minIntrinsicWidth()/maxIntrinsicWidth() and minIntrinsicHeight()/maxIntrinsicHeight()"

    invoke-static {v1}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_5
    :goto_1
    iget-object v1, v2, Lg1/I;->n0:Lg1/M;

    iget-object v2, v1, Lg1/M;->d:Lg1/E;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    if-eqz v2, :cond_8

    const/4 v3, 0x1

    if-eq v2, v3, :cond_8

    const/4 v3, 0x2

    if-eq v2, v3, :cond_7

    const/4 v3, 0x3

    if-ne v2, v3, :cond_6

    goto :goto_2

    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Measurable could be only measured from the parent\'s measure or layout block. Parents state is "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v1, Lg1/M;->d:Lg1/E;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7
    :goto_2
    sget-object v1, Lg1/G;->J:Lg1/G;

    goto :goto_3

    :cond_8
    sget-object v1, Lg1/G;->I:Lg1/G;

    :goto_3
    iput-object v1, p0, Lg1/W;->R:Lg1/G;

    goto :goto_4

    :cond_9
    sget-object v1, Lg1/G;->K:Lg1/G;

    iput-object v1, p0, Lg1/W;->R:Lg1/G;

    :goto_4
    iget-object v0, v0, Lg1/M;->a:Lg1/I;

    iget-object v1, v0, Lg1/I;->j0:Lg1/G;

    sget-object v2, Lg1/G;->K:Lg1/G;

    if-ne v1, v2, :cond_a

    invoke-virtual {v0}, Lg1/I;->d()V

    :cond_a
    invoke-virtual {p0, p1, p2}, Lg1/W;->Z0(J)Z

    return-object p0
.end method

.method public final requestLayout()V
    .locals 2

    iget-object v0, p0, Lg1/W;->N:Lg1/M;

    iget-object v0, v0, Lg1/M;->a:Lg1/I;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lg1/I;->U(Z)V

    return-void
.end method

.method public final v0()V
    .locals 3

    iget-object v0, p0, Lg1/W;->N:Lg1/M;

    iget-object v0, v0, Lg1/M;->a:Lg1/I;

    const/4 v1, 0x7

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lg1/I;->V(Lg1/I;ZI)V

    return-void
.end method

.method public final x0(I)I
    .locals 1

    invoke-virtual {p0}, Lg1/W;->V0()V

    iget-object v0, p0, Lg1/W;->N:Lg1/M;

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v0

    invoke-virtual {v0}, Lg1/j0;->r1()Lg1/S;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, p1}, Le1/K;->x0(I)I

    move-result p1

    return p1
.end method

.method public final y(I)I
    .locals 1

    invoke-virtual {p0}, Lg1/W;->V0()V

    iget-object v0, p0, Lg1/W;->N:Lg1/M;

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v0

    invoke-virtual {v0}, Lg1/j0;->r1()Lg1/S;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, p1}, Le1/K;->y(I)I

    move-result p1

    return p1
.end method

.method public final z0(I)I
    .locals 1

    invoke-virtual {p0}, Lg1/W;->V0()V

    iget-object v0, p0, Lg1/W;->N:Lg1/M;

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v0

    invoke-virtual {v0}, Lg1/j0;->r1()Lg1/S;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, p1}, Le1/K;->z0(I)I

    move-result p1

    return p1
.end method
