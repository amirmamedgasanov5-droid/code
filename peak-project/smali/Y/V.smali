.class public final LY/V;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/z;


# instance fields
.field public W:LY/U;

.field public X:Z


# virtual methods
.method public final N(Lg1/Q;Le1/K;I)I
    .locals 1

    iget-object p1, p0, LY/V;->W:LY/U;

    sget-object v0, LY/U;->I:LY/U;

    if-ne p1, v0, :cond_0

    invoke-interface {p2, p3}, Le1/K;->m0(I)I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-interface {p2, p3}, Le1/K;->x0(I)I

    move-result p1

    :goto_0
    return p1
.end method

.method public final Z(Lg1/Q;Le1/K;I)I
    .locals 1

    iget-object p1, p0, LY/V;->W:LY/U;

    sget-object v0, LY/U;->I:LY/U;

    if-ne p1, v0, :cond_0

    invoke-interface {p2, p3}, Le1/K;->m0(I)I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-interface {p2, p3}, Le1/K;->x0(I)I

    move-result p1

    :goto_0
    return p1
.end method

.method public final g0(Lg1/Q;Le1/K;I)I
    .locals 0

    invoke-interface {p2, p3}, Le1/K;->y(I)I

    move-result p1

    return p1
.end method

.method public final m(Le1/N;Le1/K;J)Le1/M;
    .locals 3

    iget-object v0, p0, LY/V;->W:LY/U;

    sget-object v1, LY/U;->I:LY/U;

    if-ne v0, v1, :cond_0

    invoke-static {p3, p4}, LD1/a;->g(J)I

    move-result v0

    invoke-interface {p2, v0}, Le1/K;->m0(I)I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-static {p3, p4}, LD1/a;->g(J)I

    move-result v0

    invoke-interface {p2, v0}, Le1/K;->x0(I)I

    move-result v0

    :goto_0
    const/4 v1, 0x0

    if-gez v0, :cond_1

    move v0, v1

    :cond_1
    if-ltz v0, :cond_2

    goto :goto_1

    :cond_2
    const-string v2, "width must be >= 0"

    invoke-static {v2}, LD1/i;->a(Ljava/lang/String;)V

    :goto_1
    const v2, 0x7fffffff

    invoke-static {v0, v0, v1, v2}, LD1/b;->h(IIII)J

    move-result-wide v0

    iget-boolean v2, p0, LY/V;->X:Z

    if-eqz v2, :cond_3

    invoke-static {p3, p4, v0, v1}, LD1/b;->e(JJ)J

    move-result-wide v0

    :cond_3
    invoke-interface {p2, v0, v1}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    iget p3, p2, Le1/X;->I:I

    iget p4, p2, Le1/X;->J:I

    new-instance v0, LR2/B;

    const/4 v1, 0x3

    invoke-direct {v0, p2, v1}, LR2/B;-><init>(Le1/X;I)V

    sget-object p2, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, p3, p4, p2, v0}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method

.method public final p0(Lg1/Q;Le1/K;I)I
    .locals 0

    invoke-interface {p2, p3}, Le1/K;->z0(I)I

    move-result p1

    return p1
.end method
