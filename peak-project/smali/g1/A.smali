.class public final Lg1/A;
.super Lg1/S;
.source "SourceFile"


# instance fields
.field public final synthetic c0:Lg1/B;


# direct methods
.method public constructor <init>(Lg1/B;)V
    .locals 0

    iput-object p1, p0, Lg1/A;->c0:Lg1/B;

    invoke-direct {p0, p1}, Lg1/S;-><init>(Lg1/j0;)V

    return-void
.end method


# virtual methods
.method public final Q0(Le1/l;)I
    .locals 2

    invoke-static {p0, p1}, Lg1/f;->c(Lg1/Q;Le1/l;)I

    move-result v0

    iget-object v1, p0, Lg1/S;->b0:LO/D;

    invoke-virtual {v1, v0, p1}, LO/D;->h(ILjava/lang/Object;)V

    return v0
.end method

.method public final m0(I)I
    .locals 2

    iget-object v0, p0, Lg1/A;->c0:Lg1/B;

    iget-object v1, v0, Lg1/B;->x0:Lg1/z;

    iget-object v0, v0, Lg1/j0;->X:Lg1/j0;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lg1/j0;->r1()Lg1/S;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v1, p0, v0, p1}, Lg1/z;->Z(Lg1/Q;Le1/K;I)I

    move-result p1

    return p1
.end method

.method public final q(J)Le1/X;
    .locals 2

    invoke-virtual {p0, p1, p2}, Le1/X;->N0(J)V

    new-instance v0, LD1/a;

    invoke-direct {v0, p1, p2}, LD1/a;-><init>(J)V

    iget-object v0, p0, Lg1/A;->c0:Lg1/B;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v0, Lg1/B;->x0:Lg1/z;

    iget-object v0, v0, Lg1/j0;->X:Lg1/j0;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lg1/j0;->r1()Lg1/S;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v1, p0, v0, p1, p2}, Lg1/z;->m(Le1/N;Le1/K;J)Le1/M;

    move-result-object p1

    invoke-static {p0, p1}, Lg1/S;->i1(Lg1/S;Le1/M;)V

    return-object p0
.end method

.method public final x0(I)I
    .locals 2

    iget-object v0, p0, Lg1/A;->c0:Lg1/B;

    iget-object v1, v0, Lg1/B;->x0:Lg1/z;

    iget-object v0, v0, Lg1/j0;->X:Lg1/j0;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lg1/j0;->r1()Lg1/S;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v1, p0, v0, p1}, Lg1/z;->N(Lg1/Q;Le1/K;I)I

    move-result p1

    return p1
.end method

.method public final y(I)I
    .locals 2

    iget-object v0, p0, Lg1/A;->c0:Lg1/B;

    iget-object v1, v0, Lg1/B;->x0:Lg1/z;

    iget-object v0, v0, Lg1/j0;->X:Lg1/j0;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lg1/j0;->r1()Lg1/S;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v1, p0, v0, p1}, Lg1/z;->g0(Lg1/Q;Le1/K;I)I

    move-result p1

    return p1
.end method

.method public final z0(I)I
    .locals 2

    iget-object v0, p0, Lg1/A;->c0:Lg1/B;

    iget-object v1, v0, Lg1/B;->x0:Lg1/z;

    iget-object v0, v0, Lg1/j0;->X:Lg1/j0;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lg1/j0;->r1()Lg1/S;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v1, p0, v0, p1}, Lg1/z;->p0(Lg1/Q;Le1/K;I)I

    move-result p1

    return p1
.end method
