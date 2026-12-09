.class public final LY/n0;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/z;


# instance fields
.field public W:F

.field public X:F


# virtual methods
.method public final N(Lg1/Q;Le1/K;I)I
    .locals 0

    invoke-interface {p2, p3}, Le1/K;->x0(I)I

    move-result p2

    iget p3, p0, LY/n0;->W:F

    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result p3

    if-nez p3, :cond_0

    iget p3, p0, LY/n0;->W:F

    invoke-interface {p1, p3}, LD1/c;->A(F)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-ge p2, p1, :cond_1

    move p2, p1

    :cond_1
    return p2
.end method

.method public final Z(Lg1/Q;Le1/K;I)I
    .locals 0

    invoke-interface {p2, p3}, Le1/K;->m0(I)I

    move-result p2

    iget p3, p0, LY/n0;->W:F

    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result p3

    if-nez p3, :cond_0

    iget p3, p0, LY/n0;->W:F

    invoke-interface {p1, p3}, LD1/c;->A(F)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-ge p2, p1, :cond_1

    move p2, p1

    :cond_1
    return p2
.end method

.method public final g0(Lg1/Q;Le1/K;I)I
    .locals 0

    invoke-interface {p2, p3}, Le1/K;->y(I)I

    move-result p2

    iget p3, p0, LY/n0;->X:F

    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result p3

    if-nez p3, :cond_0

    iget p3, p0, LY/n0;->X:F

    invoke-interface {p1, p3}, LD1/c;->A(F)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-ge p2, p1, :cond_1

    move p2, p1

    :cond_1
    return p2
.end method

.method public final m(Le1/N;Le1/K;J)Le1/M;
    .locals 5

    iget v0, p0, LY/n0;->W:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    invoke-static {p3, p4}, LD1/a;->j(J)I

    move-result v0

    if-nez v0, :cond_2

    iget v0, p0, LY/n0;->W:F

    invoke-interface {p1, v0}, LD1/c;->A(F)I

    move-result v0

    invoke-static {p3, p4}, LD1/a;->h(J)I

    move-result v2

    if-gez v0, :cond_0

    move v0, v1

    :cond_0
    if-le v0, v2, :cond_1

    goto :goto_0

    :cond_1
    move v2, v0

    goto :goto_0

    :cond_2
    invoke-static {p3, p4}, LD1/a;->j(J)I

    move-result v2

    :goto_0
    invoke-static {p3, p4}, LD1/a;->h(J)I

    move-result v0

    iget v3, p0, LY/n0;->X:F

    invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-static {p3, p4}, LD1/a;->i(J)I

    move-result v3

    if-nez v3, :cond_5

    iget v3, p0, LY/n0;->X:F

    invoke-interface {p1, v3}, LD1/c;->A(F)I

    move-result v3

    invoke-static {p3, p4}, LD1/a;->g(J)I

    move-result v4

    if-gez v3, :cond_3

    goto :goto_1

    :cond_3
    move v1, v3

    :goto_1
    if-le v1, v4, :cond_4

    goto :goto_2

    :cond_4
    move v4, v1

    goto :goto_2

    :cond_5
    invoke-static {p3, p4}, LD1/a;->i(J)I

    move-result v4

    :goto_2
    invoke-static {p3, p4}, LD1/a;->g(J)I

    move-result p3

    invoke-static {v2, v0, v4, p3}, LD1/b;->a(IIII)J

    move-result-wide p3

    invoke-interface {p2, p3, p4}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    iget p3, p2, Le1/X;->I:I

    iget p4, p2, Le1/X;->J:I

    new-instance v0, LR2/B;

    const/4 v1, 0x5

    invoke-direct {v0, p2, v1}, LR2/B;-><init>(Le1/X;I)V

    sget-object p2, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, p3, p4, p2, v0}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method

.method public final p0(Lg1/Q;Le1/K;I)I
    .locals 0

    invoke-interface {p2, p3}, Le1/K;->z0(I)I

    move-result p2

    iget p3, p0, LY/n0;->X:F

    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result p3

    if-nez p3, :cond_0

    iget p3, p0, LY/n0;->X:F

    invoke-interface {p1, p3}, LD1/c;->A(F)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-ge p2, p1, :cond_1

    move p2, p1

    :cond_1
    return p2
.end method
