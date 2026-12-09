.class public final Lg1/B;
.super Lg1/j0;
.source "SourceFile"


# static fields
.field public static final z0:LO0/h;


# instance fields
.field public x0:Lg1/z;

.field public y0:Lg1/A;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    invoke-static {}, LO0/q;->g()LO0/h;

    move-result-object v0

    sget v1, LO0/u;->h:I

    sget-wide v1, LO0/u;->e:J

    invoke-virtual {v0, v1, v2}, LO0/h;->e(J)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, LO0/h;->k(F)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, LO0/h;->l(I)V

    sput-object v0, Lg1/B;->z0:LO0/h;

    return-void
.end method

.method public constructor <init>(Lg1/I;Lg1/z;)V
    .locals 1

    invoke-direct {p0, p1}, Lg1/j0;-><init>(Lg1/I;)V

    iput-object p2, p0, Lg1/B;->x0:Lg1/z;

    iget-object p1, p1, Lg1/I;->O:Lg1/I;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    new-instance v0, Lg1/A;

    invoke-direct {v0, p0}, Lg1/A;-><init>(Lg1/B;)V

    :cond_0
    iput-object v0, p0, Lg1/B;->y0:Lg1/A;

    check-cast p2, LH0/p;

    iget-object p1, p2, LH0/p;->I:LH0/p;

    iget p1, p1, LH0/p;->K:I

    and-int/lit16 p1, p1, 0x200

    if-nez p1, :cond_1

    return-void

    :cond_1
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1
.end method


# virtual methods
.method public final H0(JFLK4/c;)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-wide v1, p1

    move v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lg1/j0;->I1(JFLK4/c;LR0/c;)V

    invoke-virtual {p0}, Lg1/B;->U1()V

    return-void
.end method

.method public final H1(LO0/s;LR0/c;)V
    .locals 9

    iget-object v0, p0, Lg1/j0;->X:Lg1/j0;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v0, p1, p2}, Lg1/j0;->m1(LO0/s;LR0/c;)V

    iget-object p2, p0, Lg1/j0;->W:Lg1/I;

    invoke-static {p2}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object p2

    check-cast p2, Lh1/v;

    invoke-virtual {p2}, Lh1/v;->getShowLayoutBounds()Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lg1/j0;->X:Lg1/j0;

    if-eqz p2, :cond_1

    iget-wide v0, p0, Le1/X;->K:J

    iget-wide v2, p2, Le1/X;->K:J

    invoke-static {v0, v1, v2, v3}, LD1/l;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-wide v0, p2, Lg1/j0;->h0:J

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, LD1/j;->b(JJ)Z

    move-result p2

    if-nez p2, :cond_1

    :cond_0
    iget-wide v0, p0, Le1/X;->K:J

    const/16 p2, 0x20

    shr-long v2, v0, p2

    long-to-int p2, v2

    int-to-float p2, p2

    const/high16 v2, 0x3f000000    # 0.5f

    sub-float v6, p2, v2

    const-wide v3, 0xffffffffL

    and-long/2addr v0, v3

    long-to-int p2, v0

    int-to-float p2, p2

    sub-float v7, p2, v2

    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v5, 0x3f000000    # 0.5f

    sget-object v8, Lg1/B;->z0:LO0/h;

    move-object v3, p1

    invoke-interface/range {v3 .. v8}, LO0/s;->j(FFFFLO0/h;)V

    :cond_1
    return-void
.end method

.method public final I0(JFLR0/c;)V
    .locals 6

    const/4 v4, 0x0

    move-object v0, p0

    move-wide v1, p1

    move v3, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lg1/j0;->I1(JFLK4/c;LR0/c;)V

    invoke-virtual {p0}, Lg1/B;->U1()V

    return-void
.end method

.method public final Q0(Le1/l;)I
    .locals 1

    iget-object v0, p0, Lg1/B;->y0:Lg1/A;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lg1/S;->b0:LO/D;

    invoke-virtual {v0, p1}, LO/D;->d(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_0

    iget-object v0, v0, LO/D;->c:[I

    aget p1, v0, p1

    goto :goto_0

    :cond_0
    const/high16 p1, -0x80000000

    goto :goto_0

    :cond_1
    invoke-static {p0, p1}, Lg1/f;->c(Lg1/Q;Le1/l;)I

    move-result p1

    :goto_0
    return p1
.end method

.method public final U1()V
    .locals 1

    iget-boolean v0, p0, Lg1/Q;->R:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lg1/j0;->E1()V

    invoke-virtual {p0}, Lg1/j0;->b1()Le1/M;

    move-result-object v0

    invoke-interface {v0}, Le1/M;->d()V

    iget-object v0, p0, Lg1/j0;->X:Lg1/j0;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    return-void
.end method

.method public final V1(Lg1/z;)V
    .locals 1

    iget-object v0, p0, Lg1/B;->x0:Lg1/z;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    move-object v0, p1

    check-cast v0, LH0/p;

    iget-object v0, v0, LH0/p;->I:LH0/p;

    iget v0, v0, LH0/p;->K:I

    and-int/lit16 v0, v0, 0x200

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_1
    :goto_0
    iput-object p1, p0, Lg1/B;->x0:Lg1/z;

    return-void
.end method

.method public final m0(I)I
    .locals 2

    iget-object v0, p0, Lg1/B;->x0:Lg1/z;

    iget-object v1, p0, Lg1/j0;->X:Lg1/j0;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, p0, v1, p1}, Lg1/z;->Z(Lg1/Q;Le1/K;I)I

    move-result p1

    return p1
.end method

.method public final o1()V
    .locals 1

    iget-object v0, p0, Lg1/B;->y0:Lg1/A;

    if-nez v0, :cond_0

    new-instance v0, Lg1/A;

    invoke-direct {v0, p0}, Lg1/A;-><init>(Lg1/B;)V

    iput-object v0, p0, Lg1/B;->y0:Lg1/A;

    :cond_0
    return-void
.end method

.method public final q(J)Le1/X;
    .locals 2

    invoke-virtual {p0, p1, p2}, Le1/X;->N0(J)V

    iget-object v0, p0, Lg1/B;->x0:Lg1/z;

    iget-object v1, p0, Lg1/j0;->X:Lg1/j0;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, p0, v1, p1, p2}, Lg1/z;->m(Le1/N;Le1/K;J)Le1/M;

    move-result-object p1

    invoke-virtual {p0, p1}, Lg1/j0;->L1(Le1/M;)V

    invoke-virtual {p0}, Lg1/j0;->D1()V

    return-object p0
.end method

.method public final r1()Lg1/S;
    .locals 1

    iget-object v0, p0, Lg1/B;->y0:Lg1/A;

    return-object v0
.end method

.method public final t1()LH0/p;
    .locals 1

    iget-object v0, p0, Lg1/B;->x0:Lg1/z;

    check-cast v0, LH0/p;

    iget-object v0, v0, LH0/p;->I:LH0/p;

    return-object v0
.end method

.method public final x0(I)I
    .locals 2

    iget-object v0, p0, Lg1/B;->x0:Lg1/z;

    iget-object v1, p0, Lg1/j0;->X:Lg1/j0;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, p0, v1, p1}, Lg1/z;->N(Lg1/Q;Le1/K;I)I

    move-result p1

    return p1
.end method

.method public final y(I)I
    .locals 2

    iget-object v0, p0, Lg1/B;->x0:Lg1/z;

    iget-object v1, p0, Lg1/j0;->X:Lg1/j0;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, p0, v1, p1}, Lg1/z;->g0(Lg1/Q;Le1/K;I)I

    move-result p1

    return p1
.end method

.method public final z0(I)I
    .locals 2

    iget-object v0, p0, Lg1/B;->x0:Lg1/z;

    iget-object v1, p0, Lg1/j0;->X:Lg1/j0;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, p0, v1, p1}, Lg1/z;->p0(Lg1/Q;Le1/K;I)I

    move-result p1

    return p1
.end method
